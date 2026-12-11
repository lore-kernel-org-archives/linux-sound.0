Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.96
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797001490;
	b=jM0iPS5imGH/3YtL/DQKAckoQfOMOsMDx45N2MXI1KhrWlrXyc75/4tVV6wf0hgZ/dMh
	 MsFBlcmy7KBR0Tmdl5xWklGyJhQc01nnazh38VnNmx7c5/0opWk7t0fYfmTGHNnjNUepl
	 kannXh96iKpEHLSwdSIn5zimDyWVjpt7MR30EbSM80mdUYo1W07M2Ks7/4wesqUbbHVyH
	 gdtsQlMfll+BmdW6ljAeL6SMO4KGoTH8TbHOregDiSQSsbw9ibxYKjA0es99NXoadGpaE
	 Xe5fuiVE+o0BOf3fldZP4+ZqzzxfQ3w5jJM+YFLCPH30cuUwM3huvzwOADBfrTtwIyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797001490;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=j4mHdTQ6HA4oGKYR1Vb8xk4OmLeB6j/3X45dRXg3aQQ=;
	b=pCUf9slHSDM18AtZ0QDUib0DMXY2n9k5br6Vs0ZVIyCQ48/cspJiss04SQza+mK0BaxH
	 uLSae0XTYL5KdfqPpAd8MK6cHEGwsxxBj5VvMKrmHpldzkfpaqCEasnwYqIRgWGUV8Ejh
	 4vy1hKqhkbqvTHc49drrNfLSEBl9RuqjFM9p4H86cLN6MSLcqIu94nU4Y3OcyshW9U4Rq
	 5Fh5cMwEtBp5TZb+RDTdwq8N5mWkbfGzptoMtx9+HWf61Pnem6mzxLgvXPEiJkqguO6p+
	 0odE/RfImZlEjn70JqoEmXUUrJOv6OxMghbZAFAEpKaa+5Ks6o1pEO4so3FTUPtZGgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=l46emg5ohzh3zlhs3dmuq7tkra.protonmail2 header.b=F8z4q1oH;
	arc=none smtp.remote-ip=79.135.106.96
Received: from mail-10696.protonmail.ch (mail-10696.protonmail.ch [79.135.106.96])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3D6A606A31A;
	Fri, 11 Dec 2026 15:04:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3D6A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=l46emg5ohzh3zlhs3dmuq7tkra.protonmail2 header.b=F8z4q1oH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=l46emg5ohzh3zlhs3dmuq7tkra.protonmail2; t=1797001477;
	x=1797260677; bh=j4mHdTQ6HA4oGKYR1Vb8xk4OmLeB6j/3X45dRXg3aQQ=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=F8z4q1oHF7X+nk2hDQj+E8SEMBBBjntPstjv5alDUVNdHA3GfIg9jN5ctnhQ96tQU
	 w+YuMbR4YsituoVV8WbzFrVajxMB7WqQCHlLUViMp818utG2tA41Pe5OMgEnwvk4dr
	 HpausFcSaC21Hn1sP4k6Qkmn88AWQn15uvEpO9k//LwCzcu4ESrcVUwWk0oo6WUEZc
	 QAbxAA0ujwW4bod7aHZqiQP7lO4fnJnl4k3dQr26QWIeE0B9zyMfslkfUj4tjUrF86
	 jJqp4SKre2LXvCgrnLvy3ac1ZKx3nltJOPXSNJ3K3hFHJRp0xCNAnRQPKTCFt0mb1R
	 KF0lAX3gaPWIg==
Date: Fri, 11 Dec 2026 15:04:30 +0000
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
From: Djebli Zakaria <devopenm@proton.me>
Cc: Srinivas Kandagatla <srini@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org, Stephan Gerhold <stephan@gerhold.net>
Subject: Re: [PATCH 1/2] ASoC: qcom: apq8016_sbc: only set default MCLK on internal codec
Message-ID: <GQ3_iU8kisABI30r6wTTXLfW4NQ81ztnGHVkz3wFoxqv8oInTx7VfoAh7NW1MECD0PCIeq_pKpof-bsjIYwAGPUgORHWYpvlQy69Y20iJIY=@proton.me>
In-Reply-To: <faffd6a7-e05a-49df-bad4-1eae087f69c7@oss.qualcomm.com>
References: <20261210-apq8016-sbc-ext-codec-v1-0-99401bdd1121@proton.me> <20261210-apq8016-sbc-ext-codec-v1-1-99401bdd1121@proton.me> <faffd6a7-e05a-49df-bad4-1eae087f69c7@oss.qualcomm.com>
Feedback-ID: 195534043:user:proton
X-Pm-Message-ID: 18297fe5d9b4fb2b579797a2c13b88b11d7383ce
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at ... Konrad Dybcio wrote:
> I don't know the audio stuff very much, but that sounds like this
> set_sysclk() perhaps shouldn't have been here in the first place.

after checking msm8916-wcd-digital.c and all mainline DTS users of apq8016_=
sbc:

- msm8916-wcd-digital only calls devm_clk_get() + clk_prepare_enable() in p=
robe() and never calls clk_set_rate(), while its startup() expects mclk to =
be 9.6 MHz or 12.288 MHz.
- apq8016_sbc.c is currently the only place in mainline that sets GCC_CODEC=
_DIGCODEC_CLK to 9.6 MHz (via msm8916-wcd-digital's component set_sysclk).
- Every other codec currently paired with apq8016_sbc in mainline (msm8916-=
wcd-analog, adv7533, tfa989x, ak4375) lacks set_sysclk and only survived be=
cause -ENOTSUPP is ignored.

so dropping the call from apq8016_sbc.c without touching msm8916-wcd-digita=
l.c would leave mclk at whatever rate the bootloader/clock driver defaulted=
 to.

Srinivas / Mark: for v2 would you prefer to keep this compatibility check i=
n apq8016_sbc.c as-is? or move the 9.6 MHz fallback default into msm8916-wc=
d-digital.c (if the current rate is not already 9.6 or 12.288 MHz) and drop=
 the set_sysclk() call from apq8016_sbc.c entirely?

thanks.
