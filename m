Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797500240;
	b=MAdrlVQ9PQu7CL8eEGIn84Dwt4GLHTAQskerbo/VAl5ZNNLfumZ1Xb25fP44KosBMrDV
	 auNeUUdLn78q0i5ArOuUaJlHU70U5GEpuUkMMMUN7hD8jQJyN58pNlofwsrPd7SrfviBS
	 2j/Z+F366aNOdvs1Bj98vgtCMP7oeXfKgqWVd+eWFmeEHSoEUtqjjFrcDVpDg/T/FWi2Q
	 hAP4fZw0C4L2mpcBVI1a/Ed+jU1qgEs16aKJYkwaC1v+Fp4UPy7caJbH3f5oE5Eq84thj
	 DQ8LePm7Fzt5aJSRiDxefG2XNzRfeR4tZx+W2XpTIVvYQDd8RSvb8RqK50priogB9Nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797500240;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Gg5cV/UkFtBNC33/nZXZy9ymyPrnHXR9sBMy5r4lBb8=;
	b=dyYok+SEXK08Pu0kRf1tQGnSdE6y296tGgzLb5OBGbgU31IQ9wnhIfXAILgj0LpUYq3f
	 85EwCFS27QuY6CztZIwfaa7lwX45P2mIAAYYNg2GM5wWM1EyQ4MXeZv5i4NLCNVRL2SUv
	 4iLWFhJXnzh8NKcDwYToCTZUC92VjiiAcxvUdSGpNy7H9H+Lh5VoF1f1SJBkmV3RNrZwa
	 1LsHYxblhHhbTaiZvF1QmHidKYWMzbl/q14D3etZoO8n0B0hkBAYGK/6UT9LjKwO1+1pl
	 uUsbp3mlkavW+zKrT4t1Y9ZsvtO5YGX4ICglMI3aBegJyOY0yWS6nK4lYpz4zjOGkCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ovfrappc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BBC4606A31D;
	Thu, 17 Dec 2026 09:37:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ovfrappc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E157B1F00936;
	Thu, 17 Dec 2026 09:37:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797500240;
	bh=Gg5cV/UkFtBNC33/nZXZy9ymyPrnHXR9sBMy5r4lBb8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OvfrappcWPr5eWEwUMvG/fyz2h4Wcf/ihlLb6KF9ZZIcNnRdwFusTYp45vQtuVBP6
	 f7uKurL/aRqpvfpsYFsFOmTtNZdVZ7rXgwnYgNVozuPW3d7DOckGhVayNx8f8Zu2Ii
	 DnTX6QVt0f8xe7Xy7kuUKsrfdaEKwSF82nh2t1LuifurV7qtR4lkp5VuBojwS3hsDz
	 ucsx9Fl3L4pEWCkEkWNsMCJMFAepgSyaCcNBZQka/2EIds0NggVJzSSsNsqM+O2I9/
	 /sedfQJrWfwzOKLjaLMe6Z9IfLU6VNIe9OtBWijiosqDwVsArYov91MUwgp5W1BtkS
	 g/MOrd2Wwfzmg==
Message-ID: <sashiko-outbox-274901@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 03/15] ASoC: qcom: sc8280xp: detach the DP jacks on
 exit
Reply-To: sashiko-reviews@lists.linux.dev
To: "Neil Armstrong" <neil.armstrong@linaro.org>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261217-topic-sm8650-lpass-cpu-fixes-v2-3-e7923adc2ccc@linaro.org>
References: <20261217-topic-sm8650-lpass-cpu-fixes-v2-0-e7923adc2ccc@linaro.org>
 <20261217-topic-sm8650-lpass-cpu-fixes-v2-3-e7923adc2ccc@linaro.org>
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
Date: Thu, 17 Dec 2026 09:37:19 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ASoC: qcom: qcom_snd_dp_jack_cleanup() duplicates headset
  cleanup helper
--

commit 9f902bb938f581746d30ca5cee7b9e2fcada5ed7
Author: Neil Armstrong <neil.armstrong@linaro.org>

ASoC: qcom: sc8280xp: detach the DP jacks on exit

This commit adds qcom_snd_dp_jack_cleanup() to detach the jack from
codec components and calls it from sc8280xp_snd_exit() for DisplayPort
links.

> diff --git a/sound/soc/qcom/common.c b/sound/soc/qcom/common.c
> index 79f5f34e87e68..aafe12981cced 100644
> --- a/sound/soc/qcom/common.c
> +++ b/sound/soc/qcom/common.c
> @@ -563,5 +563,15 @@ int qcom_snd_dp_jack_setup(struct snd_soc_pcm_runtim=
e *rtd,
>  }
>  EXPORT_SYMBOL_GPL(qcom_snd_dp_jack_setup);
> =20
> +void qcom_snd_dp_jack_cleanup(struct snd_soc_pcm_runtime *rtd)
> +{
> +	struct snd_soc_dai *codec_dai;
> +	int i;
> +
> +	for_each_rtd_codec_dais(rtd, i, codec_dai)
> +		snd_soc_component_set_jack(codec_dai->component, NULL, NULL);
> +}
> +EXPORT_SYMBOL_GPL(qcom_snd_dp_jack_cleanup);

[Severity: Low]
Does qcom_snd_dp_jack_cleanup() need to duplicate
qcom_snd_headset_jack_cleanup() and export a second identical symbol?

qcom_snd_headset_jack_cleanup() in the same file has the exact same
signature and body, and qcom_snd_wcd_jack_cleanup() already delegates to
it.  Reusing a single shared helper (such as qcom_snd_jack_cleanup())
would avoid the duplicate implementation and export.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-topic-sm86=
50-lpass-cpu-fixes-v2-0-e7923adc2ccc@linaro.org?part=3D3
