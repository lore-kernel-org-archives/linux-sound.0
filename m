Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797182994;
	b=gybalxB3FBEJq+b/S+CZOK6UfnwZnspdxADDbI2YWNge5AwvGQj7S86pC362T/jWqSJE
	 gFGvYkwVW1M83RVKIGlQFwDms6qi8UvyRvqC/rYhJjORmEwqYO6EsHZs7ydB3g98ha2md
	 KlXG2tYYwZoHkW5rOrDAtv3W+lHpUFZft+sA3Rt0ULiFpjEgSKaLR/RHbS+p9tmu4atb2
	 PGb6ktnFvq4iTxJEryBoe+UcV2r7LSJMhmzOKAARaxUfzlQ2CGo9nQosXQ1ZlDdoILyJh
	 O1ofVlH9PQTlQQiMh2lmiNHmdmiC9SbKOgX8G2uKlS8ikeBUfPoYA4ScJamuTfFvSSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797182994;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=X/q3QgTiuxG63MVJuRprpieyngS9k3Zw11BfI1SvUBk=;
	b=c/tCVNamlvgdm+y2s22o1fIDHSln270JPaQmIGq38PczrdXUFhV1JfgweQ88+0PBNVGf
	 sP5f5O661DW/l23PjTYqttDCF3wwT91yTJIB3l3Rwu8Iy78EdQwBWrfu7MPnKVZstGUF5
	 rmvdpv67hYW8X/d2mcntszv0t72U0U6zfRDK05OSoIrtBIcSsVVmOHKQSS2RDw0mcMIlU
	 MuoaxSZdMtLiLemQfPNKn0NK6mH4Qpi8BYh0EvV5V4J+3C97f2+awIicbZubfvqFEAVLE
	 pTgZjMcqcB4vYQL8oLMjhj9JDwtLS/UfTCtL5dZhjdKBZweCEuTeaiv1wxU2c1SebpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XjgOz+gV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C040606A31D
	for <linux-sound@vger.kernel.org>; Sun, 13 Dec 2026 17:29:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XjgOz+gV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9531F1F01562;
	Sun, 13 Dec 2026 17:29:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797182993;
	bh=X/q3QgTiuxG63MVJuRprpieyngS9k3Zw11BfI1SvUBk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XjgOz+gV0vkxol1FxF0K4LOs12agpqFk02ixfSAMCWIP86mgxPraaqnN5KcU7sOEZ
	 VehnZF8DjIex9gX7caDc/wSeS70cVmvMTjeG9t2sT3S5Vw2H1DBHHtxr+AP/dvzZs+
	 rUgtH0RitR8yFYvVLW1/LDoOVMJCJ4BBkNVedUVRH77XgA25hADi7M7qEIjIWpKwpG
	 lVqFSX/KSODPtZih2eUhf4zk3Ts1BCjbVtimezwhOf6eS+a3xRiVVTm0jC4GRPeiV4
	 p0qOMdK6C8vB1klHRM8wFhI0Uc33k7j08n+ZgpBdOOkUn54rfsakc1bIH3Mzhxdr+T
	 js6MuJG+1QYew==
Message-ID: <sashiko-outbox-267083@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] ASoC: qcom: q6apm: don't log an expected SPF state
 timeout
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yong Zhang" <zy349931@163.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261213171805.27296-1-zy349931@163.com>
References: <20261213171805.27296-1-zy349931@163.com>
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
Date: Sun, 13 Dec 2026 17:29:51 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ASoC: qcom: q6apm: masks apm_probe() callback-order timeout
  as boot delay
- [Low] ASoC: qcom: audioreach: unnecessary EXPORT_SYMBOL_GPL and
  wrapper duplication
--

commit 20c0d73faa90c57825d793697af12dcc288caeaf
Author: Yong Zhang <zy349931@163.com>

ASoC: qcom: q6apm: don't log an expected SPF state timeout

This commit adds audioreach_send_cmd_sync_may_timeout() to log command
timeouts at debug level instead of error level, and uses it in
q6apm_get_apm_state() for APM_CMD_GET_SPF_STATE queries.

> diff --git a/sound/soc/qcom/qdsp6/audioreach.c b/sound/soc/qcom/qdsp6/aud=
ioreach.c
> index d439e2ba3ae0a..7a425e47333d6 100644
> --- a/sound/soc/qcom/qdsp6/audioreach.c
> +++ b/sound/soc/qcom/qdsp6/audioreach.c

[ ... ]

> @@ -618,8 +623,28 @@ int audioreach_send_cmd_sync(struct device *dev, gpr=
_device_t *gdev,
>  	mutex_unlock(cmd_lock);
>  	return rc;
>  }
> +
> +int audioreach_send_cmd_sync(struct device *dev, gpr_device_t *gdev,
> +			     struct gpr_ibasic_rsp_result_t *result, struct mutex *cmd_lock,
> +			     gpr_port_t *port, wait_queue_head_t *cmd_wait,
> +			     struct gpr_pkt *pkt, uint32_t rsp_opcode)
> +{
> +	return audioreach_send_cmd_sync_common(dev, gdev, result, cmd_lock, por=
t,
> +					       cmd_wait, pkt, rsp_opcode, false);
> +}
>  EXPORT_SYMBOL_GPL(audioreach_send_cmd_sync);
> =20
> +int audioreach_send_cmd_sync_may_timeout(struct device *dev, gpr_device_=
t *gdev,
> +					 struct gpr_ibasic_rsp_result_t *result,
> +					 struct mutex *cmd_lock, gpr_port_t *port,
> +					 wait_queue_head_t *cmd_wait,
> +					 struct gpr_pkt *pkt, uint32_t rsp_opcode)
> +{
> +	return audioreach_send_cmd_sync_common(dev, gdev, result, cmd_lock, por=
t,
> +					       cmd_wait, pkt, rsp_opcode, true);
> +}
> +EXPORT_SYMBOL_GPL(audioreach_send_cmd_sync_may_timeout);

[Severity: Low]
Does audioreach_send_cmd_sync_may_timeout() need to be exported with
EXPORT_SYMBOL_GPL()?

Its only caller is q6apm_send_cmd_sync_common() in q6apm.c, which is
linked into the same snd-q6apm module.

Making the common helper an internal cross-file function and passing
may_timeout directly would avoid both the unused export and the
duplicated 8-argument call in q6apm_send_cmd_sync_common().

[ ... ]

> diff --git a/sound/soc/qcom/qdsp6/q6apm.c b/sound/soc/qcom/qdsp6/q6apm.c
> index 4cb597d737b16..e8a0427814b6a 100644
> --- a/sound/soc/qcom/qdsp6/q6apm.c
> +++ b/sound/soc/qcom/qdsp6/q6apm.c

[ ... ]

> @@ -149,7 +161,11 @@ static int q6apm_get_apm_state(struct q6apm *apm)
>  	if (IS_ERR(pkt))
>  		return PTR_ERR(pkt);
> =20
> -	q6apm_send_cmd_sync(apm, pkt, APM_CMD_RSP_GET_SPF_STATE);
> +	/*
> +	 * This query also serves as a DSP readiness check, and the DSP may
> +	 * still be booting when it is sent; a timeout here is expected.
> +	 */
> +	q6apm_send_cmd_sync_common(apm, pkt, APM_CMD_RSP_GET_SPF_STATE, true);
> =20
>  	return apm->state;
>  }

[Severity: Medium]
Does this mask a callback-ordering bug in apr_device_probe() rather than
an expected DSP boot delay?

apr_device_probe() installs adev->svc.callback only after adrv->probe()
returns:

drivers/soc/qcom/apr.c:apr_device_probe() {
	...
	ret =3D adrv->probe(adev);
	if (!ret)
		adev->svc.callback =3D adrv->gpr_callback;
	...
}

Because apm_probe() calls q6apm_get_apm_state() synchronously before
returning, adev->svc.callback is NULL while it waits, so
gpr_do_rx_callback() silently drops the reply even if the DSP is already
up.  That causes a 5-second boot stall and explains why a delay failed.

Commit ef7062864c05 ("ASoC: qcom: q6apm: Guard callbacks until probe
data is ready") already prepared for registering adev->svc.callback
before adrv->probe().  Silencing this log leaves the stall unfixed and
also hides real post-probe DSP timeouts in prm_probe().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213171805.2729=
6-1-zy349931@163.com?part=3D1
