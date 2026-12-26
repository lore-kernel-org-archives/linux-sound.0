Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798309313;
	b=oLQJA52NY0NsZsszwsYPlr5CxlyHPutqhkqoQW+572Z2W3ElNFft3Zvzu0bVIYb1M9hh
	 dBDIEyySnWEiCOWVS0xK2f+TDdbDu1vUllHyoJkfNLez0s14J/rdbGS1XBwpO9jrnXUm9
	 aGHJKd+RaDv8qYv/KDclKgi5OqNQqSDriJ9u9f7qONTE1OtH/4YnTCHObgDHYhmF4KNMH
	 1fuTwFkGUaEHz3ZRvcLq57gOontXmtkzCPMPMA+/4KtOftKZrdtVixU886T6HY2HMbfLT
	 OOVqIdQvMoq/l6luNkUE+iHLfXFph1J07iMsxWlk9tuyIAeIlb7N8LQPCpjSB48B8NQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798309313;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=oE5l5LGtYOEc2XxsLwWXH4+3Idb0MfiIH+1Nw9Vc490=;
	b=0SA27Ox9tdip/02LBf3KqK3ioJRpiK7rSNksZ1juIpDwIpMngRMFdUsOoIyZ8PiUdtWy
	 OuvOXL9LVMjUgL00/wfDNQYehyw87/DoyFzKouGo6YCd7QceNPhOoBGVvUI3wj4+sJ92U
	 I+pytnlEvb4tuEx1OgeurrhjltSFEKovVPakwuNlJohO3iznhj64bvLYjQzmWZzpyy8Bd
	 Vn8t0Ou/EhWmiiXhdcQS3JxMLqqa0U4CZDmCTDkkI57fw7y4xbiWhocVqZLulYV2aoA9C
	 4nFZp8As6YZSqG2nWsbH0M7z0vhlf2MIq4cbIV9FRJrDb7a8191a1uju6yzX9JAURPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EMKWH6IX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66FFB606A31A;
	Sat, 26 Dec 2026 18:21:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EMKWH6IX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 279A01F000D9;
	Sat, 26 Dec 2026 18:21:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798309313;
	bh=oE5l5LGtYOEc2XxsLwWXH4+3Idb0MfiIH+1Nw9Vc490=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EMKWH6IXxHttBBZmWYpZIvBLI9iywTQ/AnCKx5sZLKwWDC787BUOZmlImxxciZr/E
	 IRzGdd/A9nfiXQwMuiF6tV3f57zr7jRrwiwG4dE42Uk3yuQ2euAor2l8gHrqquMFmx
	 jCDnfYAw4iSB9O+M+ArAYQuWX5FUJIs6kW11ESvc2twt6qxw2ewQTUwP6ZKFxRbafR
	 +vWrTvGf6VN5AYZd0pe6FlSjkaIRdj9mS2+z5R06DflEytog7iOxFJIsM8fzywz/Mc
	 3VIgmpnWkLhBv9vwlw2mVJoEsk1XY6DNxQG8feUemV+EyNjO1uF6F0FMBFcDhMp4AL
	 ZNgKAu7KEu61g==
Message-ID: <sashiko-outbox-289159@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ASoC: qdsp6: q6routing: Serialize
 q6routing_stream_close() with routing lock
Reply-To: sashiko-reviews@lists.linux.dev
To: "Bin Kong" <0x200kb@gmail.com>
Cc: linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org
In-Reply-To: <20261227-lumia-11-q6routing-close-lock-v1-1-7f025e6dd1b6@gmail.com>
References: <20261227-lumia-11-q6routing-close-lock-v1-1-7f025e6dd1b6@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sat, 26 Dec 2026 18:21:52 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] ASoC: qdsp6: routing_data UAF and NULL deref in
  q6routing_stream_close()
--

commit 948d3a8c0f5a7ca2dc0c5cf715705d8a8267e6ed
Author: Bin Kong <0x200kb@gmail.com>

ASoC: qdsp6: q6routing: Serialize q6routing_stream_close() with routing lock

This commit checks that routing_data is non-NULL and holds
routing_data->lock across q6routing_stream_close() to serialize session
teardown with q6routing_stream_open().

> diff --git a/sound/soc/qcom/qdsp6/q6routing.c b/sound/soc/qcom/qdsp6/q6ro=
uting.c
> index 5e532b8336dfe..a0632ef91a46b 100644
> --- a/sound/soc/qcom/qdsp6/q6routing.c
> +++ b/sound/soc/qcom/qdsp6/q6routing.c
> @@ -481,9 +481,15 @@ void q6routing_stream_close(int fedai_id, int stream=
_type)
>  	struct session_data *session;
>  	int idx;
> =20
> +	if (!routing_data)
> +		return;
> +
> +	mutex_lock(&routing_data->lock);
>  	session =3D get_session_from_id(routing_data, fedai_id);
> -	if (!session)
> +	if (!session) {
> +		mutex_unlock(&routing_data->lock);
>  		return;
> +	}
> =20
>  	for_each_set_bit(idx, &session->copp_map, MAX_COPPS_PER_PORT) {
>  		if (session->copps[idx]) {
> @@ -494,6 +500,7 @@ void q6routing_stream_close(int fedai_id, int stream_=
type)
> =20
>  	session->fedai_id =3D -1;
>  	session->copp_map =3D 0;
> +	mutex_unlock(&routing_data->lock);
>  }

[Severity: High]
Can routing_data be cleared and freed concurrently while
q6routing_stream_close() holds routing_data->lock?

During ADSP subsystem restart or driver unbind, q6pcm_routing_remove()
clears routing_data without waiting for active callers, and devres then
frees the allocation.

While holding routing_data->lock, q6adm_close() can drop the last copp
reference and sleep in q6adm_free_copp() -> q6adm_device_close() ->
wait_event_timeout() for up to 1000 ms, opening a wide race window:

CPU0                                CPU1
q6routing_stream_close()
  if (!routing_data)
  mutex_lock(&routing_data->lock)
  q6adm_close(...)
    ... wait_event_timeout()
                                    __device_release_driver()
                                      q6pcm_routing_remove()
                                        routing_data =3D NULL
                                      device_unbind_cleanup()
                                        devres_release_all()
  session->fedai_id =3D -1            <-- use-after-free
  mutex_unlock(&routing_data->lock) <-- NULL pointer dereference

Re-reading global routing_data at mutex_unlock(&routing_data->lock) (or
between the NULL check and mutex_lock()) causes a NULL pointer
dereference.  Even if the pointer were cached locally, the session writes
and mutex_unlock() would access freed memory.

A static lock or reference count synchronizing routing_data against
q6pcm_routing_remove() would prevent teardown while stream close is in
flight.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227-lumia-11-q=
6routing-close-lock-v1-1-7f025e6dd1b6@gmail.com?part=3D1
