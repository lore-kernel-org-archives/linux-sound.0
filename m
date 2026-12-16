Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797409316;
	b=tdLMiJj3FnD1A8svDofRhLpAYnZLGIGGtYe0HJ/WBtkQiyxNqlezRxk4QZlTcyzrkfFj
	 Mavqgt9KBHL79NHV7e2f5kVtYjXPv0JOXPNlH8ls3o79PFvczl+DLPIsZr5ExJiBdZNRP
	 fRpg2A7YStFWmeFuEbP8sYixhsXQQHVJ5x+k0o+vRio7wRxcPuDmJ4QBu4K/q78gJ7QUH
	 879KmwQFcsmtSZxtKACvv/AS8IfoOtyINZAASjCM0cVCpw62vOzheH5RSBMbXS/EXO3+M
	 3fSCncm/Hp38BPs7AHggUuMvyomcz/YVFwTPX0DC9JlHwbWoy4hE3HVeg/sK8Lx4tAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797409316;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=yxLWA3MwIDvbuZG+Cj2TJpSuhTx+f2jb7KvMYmR7N0w=;
	b=1Ga235TTsla1dNxSw69J3IrG2CIgYYQx4DjOQz7xYEOA3uKa9YY4OfiH9LnMNyY3mcna
	 2DlMBYTQz8r1NyIkrJUQDq4YjGqkkO2XZIeTn+urGomDiKqJi6ZwVSrhFiNO7LkPtNu+h
	 z9vjGlLeQua9flU5rHTNLvNlizm3P64iqRGaqld+nThTYKmCcdYBs424OSTtjscxV2WNT
	 vnr6GRDT++7vkVe+WptvvaB5eJWY2emAHOz4vWjSu2uwbqDuVBYu1WgvgADGv/lOcLUQu
	 h/x6uJt5s6esQ+xhf8q8wx9/JRR4JjCHk5KczsJKJBlAkTRQE+WzcFdEPaJT+3m8gnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XCTXGKrg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4962606A31F;
	Wed, 16 Dec 2026 08:21:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XCTXGKrg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3E7A71F01565;
	Wed, 16 Dec 2026 08:21:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797409316;
	bh=yxLWA3MwIDvbuZG+Cj2TJpSuhTx+f2jb7KvMYmR7N0w=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XCTXGKrgpaF01iKcDbJFhKqsWsM1JNJglXbPK0b17t0ojWPPbqDxyUjfoLELb7cQp
	 4gqXuv/Js6NuIoscLsNLWJr56Lnnbb3Dkbnddd3DmcbT5FNl+2i5tGWux444LAF2qz
	 6ZT+U3MgK4WNMEojRoDpkqSo2ewFI6oIb6l5l7GZM3GBPZaCExG5hsih/olOyzF4oL
	 f7WKfuBpDLJLaPfo9HN82nrv/IpXLBdFsYrNy84dCLnZL0feNG/RV1+jaRYqxe+Bl1
	 B0siGIZze/iPdQ0A6qGVz9cRu8inIlzpapNK27EmVvDx73IuXvOUY1VjEDP1naBL0R
	 2g6WYYg5sCA3w==
Message-ID: <sashiko-outbox-272484@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 11/25] ASoC: qcom: audioreach: run VI module in
 calibration mode with per-speaker events
Reply-To: sashiko-reviews@lists.linux.dev
To: "Srinivas Kandagatla" <srinivas.kandagatla@oss.qualcomm.com>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261216080323.19893-12-srinivas.kandagatla@oss.qualcomm.com>
References: <20261216080323.19893-1-srinivas.kandagatla@oss.qualcomm.com>
 <20261216080323.19893-12-srinivas.kandagatla@oss.qualcomm.com>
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
Date: Wed, 16 Dec 2026 08:21:55 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ASoC: qcom: un-ratelimited dev_err() in
  q6apm_vi_calibration_event()
--

commit 98cdbf734d56f1ea4300b53a10051a850fc7c5ee
Author: Ravi Hothi <ravi.hothi@oss.qualcomm.com>

ASoC: qcom: audioreach: run VI module in calibration mode with per-speaker =
events

This commit configures the speaker protection and VI modules for
calibration mode with up to four speakers, registers for
EVENT_ID_VI_PER_SPKR_CALIBRATION events, and dispatches them from
q6apm's graph callback.

> diff --git a/sound/soc/qcom/qdsp6/q6apm.c b/sound/soc/qcom/qdsp6/q6apm.c
> index 968fb7898aa46..c410e2f6e6a3f 100644
> --- a/sound/soc/qcom/qdsp6/q6apm.c
> +++ b/sound/soc/qcom/qdsp6/q6apm.c
> @@ -562,6 +562,29 @@ int q6apm_get_hw_pointer(struct q6apm_graph *graph, =
int dir)
>  }
>  EXPORT_SYMBOL_GPL(q6apm_get_hw_pointer);
> =20
> +static void q6apm_vi_calibration_event(struct device *dev,
> +				       const struct apm_module_event *event,
> +				       int payload_size)
> +{
> +	const struct event_id_vi_per_spkr_calibration *cali;
> +	u32 num_ch;
> +
> +	if (payload_size < 0 || payload_size < (int)(sizeof(*event) + sizeof(*c=
ali))) {
> +		dev_err(dev, "VI calibration event truncated (%d bytes)\n",
> +			payload_size);
> +		return;
> +	}

[Severity: Low]
Should this use dev_err_ratelimited() instead of dev_err()?

EVENT_ID_VI_PER_SPKR_CALIBRATION is raised every audio frame in calibration
mode, and graph_callback() handles it synchronously on the single-threaded
qcom_apr_rx workqueue.  If mismatched or faulty DSP firmware sends short
event payloads, an un-ratelimited dev_err() can flood the console and stall
qcom_apr_rx, delaying other ADSP callbacks and PCM completions.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216080323.1989=
3-1-srinivas.kandagatla@oss.qualcomm.com?part=3D11
