import asyncio


class Client:
    async def _ensure_auth(self):
        self.id_token = "t"

    async def stale_feed(self, cb):
        await self._ensure_auth()
        ws_url = f"wss://feed/?idToken={self.id_token}"
        while True:
            # ruleid: feed-reconnect-with-stale-sign-in
            async with self.session.ws_connect(ws_url, heartbeat=30.0) as ws:
                pass

    async def fresh_feed(self, cb):
        while True:
            await self._ensure_auth()
            ws_url = f"wss://feed/?idToken={self.id_token}"
            # ok: feed-reconnect-with-stale-sign-in
            async with self.session.ws_connect(ws_url, heartbeat=30.0) as ws:
                pass

    async def renewed(self):
        await self._ensure_auth()
        # ok: cloud-call-with-unrenewed-sign-in
        return {"Authorization": f"Bearer {self.id_token}"}


class Button:
    async def unrenewed(self):
        # ruleid: cloud-call-with-unrenewed-sign-in
        headers = {"Authorization": f"Bearer {self.hub.client.id_token}"}
        # ruleid: cloud-reply-thrown-away
        await self.hub.client.session.post("https://api/cooking", headers=headers)

    async def checked(self, session):
        # ok: cloud-reply-thrown-away
        resp = await session.post("https://api/cooking")
        return resp.status


async def quiet():
    # ruleid: failure-swallowed
    try:
        await asyncio.sleep(0)
    except Exception:
        pass


async def said():
    # ok: failure-swallowed
    try:
        await asyncio.sleep(0)
    except Exception as err:
        print(err)
