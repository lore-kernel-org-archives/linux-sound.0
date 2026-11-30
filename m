Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796026008;
	b=KVHNTwPfgUep4pm9jHHgu44A1q0hgddCzDycyVlWUyO+MX99sov4QdCMB6tLuiPGISrZ
	 RbKN3lqcZcu+rLXM9SQwzSPbufoU7ssueu4t0EdkSgJbyQlCJz1/Jw8E6r0LmnOhhKBa/
	 tX7U9UN9CQlmoQDy43zesmdGQnMfbn/BV/Prd1oRF03iB21oQJwaSaSYlv6PFex8SskNJ
	 ic5HWymYX0kg0vtemGexzQaaATOqbdFiQcCrTDK92/E6WVGYsCjIzJpsYPePi4ftFkWwQ
	 ys6u1+O4E5SrsJfRmTw/l12KroRPGvOtP3LsSNGe2z8tMESbkfTF58keRu4ApBQAz5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796026008;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=0mwKPlGohMDgNO4c8eaEJbq7A7HR0wqc7j5wjvoPOQw=;
	b=Hzh5FLrodOPTWfKLYNv0zByCvB+jh7jbyDuCXASJDJ7g50BgRfYoAUjTJZHJD2F6WZ8t
	 vjVpoMKrUUKdGqeyZPm+Xmzp4ar4i3vBm0lOBorjyj0wm7oRTL+rE2ANYPKYRfB89XWnF
	 d91sbwu2GBfXSmcM5/Ydlogwi87XdNVvffcdIt5SC5uwUg3f8VZ9tHD+5/QhiiuUa/SZh
	 XsBgx45gLuR2Bf2SrtISiTW95Eleo3HyyZsjCS8Gb0C/4ReCu+6ANuxFODBGvDWs0sozC
	 eU/l9IzFJH/KAthjMVjlg7x48GR41p0q5atNiuyAq4lEy8ZgEbnyXHe7tvO0dS1DyRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EbOe0lwJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D04D4606A31C
	for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 08:06:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EbOe0lwJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7ECEE1F000C1;
	Mon, 30 Nov 2026 08:06:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796026008;
	bh=0mwKPlGohMDgNO4c8eaEJbq7A7HR0wqc7j5wjvoPOQw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EbOe0lwJ9PPGjIO+zDWu6gG8hqvhOKdx8alitVccNg10t9UpLOyHGUQsFj7QesL1M
	 tg8vSh0cSY205xytD3DsHDpjDNRezv//dE6yflx6mBoo3KZ9m1g+3/fzOB3bnUacET
	 yHtXNmbLjAXokCrHsr5QIXDWMgtoEgvaP59kB4NWvBPd2lMpiVMPYnJWX2EROZGEYa
	 knuIM0H8YqEhtWu2LafKD2oYCqZOGQY20wW8AZOCeO2qNZf+Waa3k2k2TaQuOYFjfV
	 RTaOKGLcxX8H7qTz/ja9wy0NnnLLzIyG8p2CBBhuHYqikHwHQVUbmT5PuODOrnc735
	 rwkHWD2fowQzQ==
Message-ID: <sashiko-outbox-240663@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 3/3] ASoC: qcom: q6prm: Keep the clock controller
 across DSP restarts
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shawn Guo" <shengchao.guo@oss.qualcomm.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261130075333.43354-4-shengchao.guo@oss.qualcomm.com>
References: <20261130075333.43354-1-shengchao.guo@oss.qualcomm.com>
 <20261130075333.43354-4-shengchao.guo@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 30 Nov 2026 08:06:48 +0000
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] ASoC: qcom: q6prm: prm_probe() restores clocks before
  gpr_callback is set
--

commit 4a0bb2e6ab244980f0fc54a884204fab1b98a0d5
Author: Shawn Guo <shengchao.guo@oss.qualcomm.com>

ASoC: qcom: q6prm: Keep the clock controller across DSP restarts

This commit keeps the q6prm clock controller platform device alive across
DSP restarts under the remoteproc platform device, detaching the q6prm
instance on remove and reattaching and restoring prepared clocks on probe.

> diff --git a/sound/soc/qcom/qdsp6/q6prm.c b/sound/soc/qcom/qdsp6/q6prm.c
> index 73b5a96e83119..861d48bdb5eaf 100644
> --- a/sound/soc/qcom/qdsp6/q6prm.c
> +++ b/sound/soc/qcom/qdsp6/q6prm.c
[ ... ]
> @@ -230,7 +350,29 @@ static int prm_probe(gpr_device_t *gdev)
>  	if (!q6apm_is_adsp_ready())
>  		return -EPROBE_DEFER;
> =20
> -	return devm_of_platform_populate(dev);
> +	ret =3D q6prm_clkctl_attach(cc);
> +	if (ret)
> +		return ret;
> +
> +	if (cc->clkctl)
> +		q6dsp_clock_dsp_up(&cc->clkctl->pdev->dev);
> +
> +	return 0;
> +}

[Severity: High]
Can q6dsp_clock_dsp_up() receive GPR responses when called from
prm_probe()?

apr_device_probe() only installs adrv->gpr_callback into
adev->svc.callback after adrv->probe() returns 0:

drivers/soc/qcom/apr.c:apr_device_probe() {
    ...
	ret =3D adrv->probe(adev);
	if (!ret)
		adev->svc.callback =3D adrv->gpr_callback;
    ...
}

While prm_probe() is running, gdev->svc.callback is still NULL, so
gpr_do_rx_callback() drops any incoming DSP reply without calling
prm_callback().  Every lost clock that q6dsp_clock_dsp_up() tries to
restore via q6prm_send_cmd_sync() will wait 5 seconds and fail with
-ETIMEDOUT, and the same applies to any clock request sent once
q6prm_clkctl_attach() publishes ctl->prm and creates ctl->pdev before
prm_probe() returns.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261130075333.4335=
4-1-shengchao.guo@oss.qualcomm.com?part=3D3
