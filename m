Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797506086;
	b=bUzZTGnzsfKkqgZmnxBfiyLG2sMuso8Pd5oNM2IoIBWF/mm/JatPGxnMHwz+HJas26wq
	 T0bf++9PlBKE305DSlanHmc2TCDYUXANz8ibvrYCQcSOTnMLZmwgiPTm5XZydHSVgyP01
	 i4/4rBo9IMjURZB1qgquhnJF/XByocFyN/8rpBYh1oKoIoq3ujaPtv/qWsyWr36M4Hyuh
	 Hiin7b8pGZphBsHnB7QS3JvzFyOlIhnfIDQoMqL7AjrMoIqn3Ja+Uj6zYKPtLz7TR+FB4
	 t4NBuK1K/PRbkiy1pYRCJq/CABzlI3eishQZDAIG6kmURwzTsgCFOa+42CJ42MByuhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797506086;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=hkaK8eQ4ybPJOJBS8Kah0KvSdEsG+Z1aGvlkQ9rsi+Q=;
	b=0BDGS+2mqvFekhkEObY9ySMhmCJpOtkYXKy8LYQ0m6Pr5yUXO7p0yvU4HquaTgq1KrCk
	 bltDB8ykD3vLPmdD04H5WOYB5bqBbO832z7R+ZoA8FHlOFJRdqYsCl6Kvb7MfNeQ5RVNg
	 8HTRZ+UiU+ENawxqeM8yIn4sEm7ic3Ys5ua2w/NzJkUDPtJoPrBFzKIF2JA53LiqH1xSz
	 4OewPlXXMIfGWg63AQJ50nqISFS2xVfcyx+Oj70T+r4yCk6Lj91v6MMR2r5FFQuZTvtOd
	 JxO9ztOgXRxO8ff7rBVHa6qfc23YNtIHKl2STL8153aJEKmYgeEHfsPRDIElQnyAQYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MMfXwZ+K;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44626606A31D
	for <linux-sound@vger.kernel.org>; Thu, 17 Dec 2026 11:14:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MMfXwZ+K
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C38121F00936;
	Thu, 17 Dec 2026 11:14:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797506085;
	bh=hkaK8eQ4ybPJOJBS8Kah0KvSdEsG+Z1aGvlkQ9rsi+Q=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MMfXwZ+K6sDrLncThVJJK7is+AhczfxZpc7hKDvf2pEdGm8qMlmcHoTnpCdFTtk7x
	 Y+IVRWO2spvx7OCRQ/vkmrAmyL2kvUJS/0Gm2D33d/9qWy1lUi+lBBvCR8deKr+KL/
	 HwqRdKzjAeE10tAlznAuDDmYVCmhhD7oR2MRbs+VrPStXhlPfdYijrITv+PthJG1BU
	 i0Tm8FXLj1o+glvKHmC3H7qogS2udQmXWTBY7M4IfswjIGKBI1iztgiM6CN494YhPo
	 lt71Co0gS4jGeeycb5pnTQHIaiubSonzK+MCf9xeoR6CYTO4PEsYVpl40wlv/IvS7s
	 YCAB5UTS7qaZg==
Message-ID: <sashiko-outbox-275109@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 09/23] soundwire: amd: fix SDW command timeout
 return value handling
Reply-To: sashiko-reviews@lists.linux.dev
To: "Vijendar Mukunda" <Vijendar.Mukunda@amd.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261217110108.3531886-10-Vijendar.Mukunda@amd.com>
References: <20261217110108.3531886-1-Vijendar.Mukunda@amd.com>
 <20261217110108.3531886-10-Vijendar.Mukunda@amd.com>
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
Date: Thu, 17 Dec 2026 11:14:44 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] soundwire: amd: swallowed ping timeout replays stale slave
  status
--

commit e44020f146a1f09c717c914b98e790512f9259f7
Author: Vijendar Mukunda <Vijendar.Mukunda@amd.com>

soundwire: amd: fix SDW command timeout return value handling

This commit changes amd_sdw_send_cmd_get_resp() to return an int status
code and pass the raw u64 response via an out-parameter, updating its
callers to check for command timeouts explicitly.

> diff --git a/drivers/soundwire/amd_manager.c b/drivers/soundwire/amd_mana=
ger.c
> index ff697440058ba..bce2ec36a8c8e 100644
> --- a/drivers/soundwire/amd_manager.c
> +++ b/drivers/soundwire/amd_manager.c

[ ... ]

> @@ -544,7 +545,10 @@ static void amd_sdw_read_and_process_ping_status(str=
uct amd_sdw_manager *amd_man
>  	u64 response;
> =20
>  	mutex_lock(&amd_manager->bus.msg_lock);
> -	response =3D amd_sdw_send_cmd_get_resp(amd_manager, 0, 0);
> +	if (amd_sdw_send_cmd_get_resp(amd_manager, 0, 0, &response)) {
> +		mutex_unlock(&amd_manager->bus.msg_lock);
> +		return;
> +	}
>  	mutex_unlock(&amd_manager->bus.msg_lock);
>  	amd_sdw_process_ping_status(response, amd_manager);
>  }

[Severity: Medium]
Can returning early here without reporting the timeout cause callers to
replay stale amd_manager->status[] entries?

In amd_sdw_update_slave_status_work(), sdw_handle_slave_status() leaves
status[] unchanged.  If status[0] is SDW_SLAVE_ATTACHED when the ping
times out, goto update_status repeats sdw_program_device_num() and the
failing ping for all SDW_MAX_DEVICES retries under bus->msg_lock.

In amd_sdw_irq_thread(), a failed ping on AMD_SDW_PREQ_INTR_STAT still
schedules amd_sdw_work with stale status[] entries, which can spuriously
detach peripherals or re-trigger alert handling.

Returning an int from amd_sdw_read_and_process_ping_status() would allow
amd_sdw_update_slave_status_work() to abort the retry loop and
amd_sdw_irq_thread() to skip scheduling amd_sdw_work on timeout.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217110108.3531=
886-1-Vijendar.Mukunda@amd.com?part=3D9
