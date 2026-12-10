Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915161;
	b=WpFzPdwb+7E0nW4OoKG7ho3nQECI07rnFZ5q8yemXV/qp+UPY9zu2lKnEo/7W3YMiuV1
	 rodWMD+F2AtX5lSj5BmVRtsalHqnWnjs5hdGagDMf5BHu7CXzkTlMubYD1Cs+eA1K4s+5
	 AzDN6+j/q7qtrY1fSPJbDiZ89AX7gmraPmo9IE/1Uj0r2Vy3jDZ9GCoINVI/55EW5p55Z
	 wta10+cVKfi36aJu3omd+xwnMMuTsc58vB5tNU0JbQkiA8/Do8NcJPQe3IHXsQExkcBJg
	 9OM3Z2bBbPd6yROREm6TctAYalKIdC/F+OHN65vORixi031Huk5TTUf+KsyLwXR17uQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915161;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=eLsxslMLsMOJImVmTo0GCivzCthQtohaYGVXNLCCMqk=;
	b=zpTBI2AdoKvFKuP5CnFIqpxnlxJRKukYd3KMjelj51nW19h9fW0AN9bsDfud50BP6mYW
	 KX8LYY93I7N2JccF8aVPWbva5DyXSlXu5bkvfMx9KlHGUdBa+Ta0r2HQCntTRUucP6ykV
	 3+VTIK5EqvmNh5XIYW62wKpN1NSoSIcSlG5UCtHBBXznPR0lcgoJcsuLo7hTd9tYiiqMA
	 fb5pbnf6RS0YQGcYshwctFO8YoWhNPVyoRr/xiyPSiUVLpiY602eEU+Z21iRLGrif+t8H
	 EYmuogfPPYhz4qyA4cQWzkMH/jVIIzwghyKo+ED1ywp77ZZa691RF3OTXAiDHFlUQTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XeiILnLk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BF19606A334;
	Thu, 10 Dec 2026 15:06:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XeiILnLk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 16A861F0092B;
	Thu, 10 Dec 2026 15:06:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796915161;
	bh=eLsxslMLsMOJImVmTo0GCivzCthQtohaYGVXNLCCMqk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XeiILnLkY7L+qAAmT/HwgPcQ81bHgHPn23Ns8Wt/UkGhfP6bRCNFpOLs80Y4jPzNQ
	 vP9/S9z84L7pnVXHnZlHl8rTYZeD+QuTSjTQvbMLofIET2Kz9ZhSlVRRjF1r/oP0d/
	 gVBDcV8DbHH2AhmE7TNzt4TcIJCtbSKmbOxI4pGuiuLKM27h+oegPqrkyy8XHk1gTN
	 1o4wkp5u4Ek17MhB97ou2Q/2FMoMYHnDm6WDP9qtwO0/Z5Yb03zZyVGpe4DuipGrRX
	 2v5qKplPcPg+mRWrRvURj/ex/K7ojcn5SIDZDy9tk4d7CmBOIdYNVVDwYSCc1s6EIK
	 G4XQEyV82xtDg==
Message-ID: <sashiko-outbox-261385@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 02/14] ASoC: qcom: sc8280xp: cleanup the WCD headset
 jack on exit
Reply-To: sashiko-reviews@lists.linux.dev
To: "Neil Armstrong" <neil.armstrong@linaro.org>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261210-topic-sm8650-lpass-cpu-fixes-v1-2-b90ed214e5f3@linaro.org>
References: <20261210-topic-sm8650-lpass-cpu-fixes-v1-0-b90ed214e5f3@linaro.org>
 <20261210-topic-sm8650-lpass-cpu-fixes-v1-2-b90ed214e5f3@linaro.org>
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
Date: Thu, 10 Dec 2026 15:06:00 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] ASoC: qcom: qcom_snd_wcd_jack_cleanup() calls undefined helper
--

commit 28278701ae8d0e5e74a20ff8237e6ae2d4766a5f
Author: Neil Armstrong <neil.armstrong@linaro.org>

ASoC: qcom: sc8280xp: cleanup the WCD headset jack on exit

This commit adds qcom_snd_wcd_jack_cleanup() to detach the WCD headset
jack and reset jack_setup, and calls it from sc8280xp_snd_exit() for
links using WCD jack setup.

> diff --git a/sound/soc/qcom/common.c b/sound/soc/qcom/common.c
> index 9116297429ec3..5a4c4dd1cb1cc 100644
> --- a/sound/soc/qcom/common.c
> +++ b/sound/soc/qcom/common.c
> @@ -521,6 +521,15 @@ int qcom_snd_wcd_jack_setup(struct snd_soc_pcm_runti=
me *rtd,
>  }
>  EXPORT_SYMBOL_GPL(qcom_snd_wcd_jack_setup);
>
> +void qcom_snd_wcd_jack_cleanup(struct snd_soc_pcm_runtime *rtd, bool *ja=
ck_setup)
> +{
> +	if (qcom_snd_is_wcd_jack_link(rtd))
> +		qcom_snd_headset_jack_cleanup(rtd);
> +
> +	*jack_setup =3D false;
> +}
> +EXPORT_SYMBOL_GPL(qcom_snd_wcd_jack_cleanup);

[Severity: High]
Is qcom_snd_is_wcd_jack_link() defined anywhere?

It is neither declared nor defined in the tree, which breaks the build
whenever CONFIG_SND_SOC_QCOM_COMMON is enabled.  The link matching logic
is still open-coded in qcom_snd_wcd_jack_setup() and can be factored out
into a shared helper.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-topic-sm86=
50-lpass-cpu-fixes-v1-0-b90ed214e5f3@linaro.org?part=3D2
