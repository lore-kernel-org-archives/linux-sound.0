Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798471860;
	b=Ec9/p+C7SwCg2+N8jmrJRIJj8mIQJWbvZ5wrcCyXlsAEUNUrtra/RgxRNEglQGRtKxmN
	 rotbmqSBDN5qbO+TEwxHlH9O8hkvpncRQzD5bOT6ARc209qAutVBZCQd1dghlgfqdNu/t
	 pbz9hwT2K9r7ZfOwXW3YEFu4BixzCHPa3w4FjZeFLYpJkPlZIcPfCzZW0lNf8cV0CMmpJ
	 2htLOpF/5ovT036Q1/LyIX3+wuKbKZ6Av6LVTtKS2hk+wtoyuEaK8xw6xzuYdRhEuNG8/
	 ZqNe5AhiiNQdoyoY2G+9RRsHGQqNg8HbDERQpJXuHmNShBZ8rYw836znT8F8xbTAQyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798471860;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=J659+LLf7RqMsrWfmL7+u7gUec+TbZ1yl06yE4urruU=;
	b=VC6YRVDtvgC9plbzxNQ+3L9oaSekXJy7njqUvVpSUc5B2mlQcf8GgCpo5gPEKKmDKlwB
	 LFJyiF6lSi1eAJ0q9gfy/2oJiigDbAQUJ13pC4koLLsSf/d4Bu/fT6Jnf804akL9aQJyO
	 jo1PwBgMRTrpaz34NMmvuyUP/MMgn4+YykRlyY3e9TlDkqlSUPoZE6wE3eEWHXtFOvStm
	 VwurGBZQc13cdiAXZc4JLdG3D7BwruGyBD8TszyjCqpxWY93PCidlQefYEL2zYK1mrRVK
	 JrDnUB5mjqkzZNPVlPOIK4e/qO9Hzw8Naam53Gwv8oKGmZKccJ3bG0k8AOd6/CoZJQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=A1QBM2gC;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F5CA606A335
	for <linux-sound@vger.kernel.org>; Mon, 28 Dec 2026 15:31:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F5CA606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=A1QBM2gC
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4f15bc78cabso1515615f8f.2
        for <linux-sound@vger.kernel.org>; Mon, 28 Dec 2026 07:31:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798471859; x=1799076659; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=J659+LLf7RqMsrWfmL7+u7gUec+TbZ1yl06yE4urruU=;
        b=A1QBM2gChk+SiTmZ3JscCec13mTJrzl/Ld0wCb5vbeyj4Tl/JmaTWdp9hQZODGc04/
         6kKbey+rH6yExnh+8ey9J1aezyh+1eaDLKL6Raoa2LoLQ+1+aCEMfzMgr2yutXx97hgc
         QJAX+2BXq9+dqkgdjdEV54eLkl5N8kwRZmepI9MCHPDjbnGsRBMb+QP2VIuo5u+gXZd3
         xf7YGV4LkINndqpxOJW3KcogV2+WnQ31kTr27r3kXgcPOjupIMiXToEhEmTHEGzyOk6t
         5tQbzqKvOx3oTThZiDPbvWSYcg/SijrGKgoa+4czdCuTNNoBwyD81uCTL+oRnEUiOqem
         8gPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798471859; x=1799076659;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=J659+LLf7RqMsrWfmL7+u7gUec+TbZ1yl06yE4urruU=;
        b=wrCVA2+pq9ruvAUjNEJgClWjtddNOgs1HUxTBRgChf+1UN6okMW+vNL9QKhdB3+tmY
         VC6MABtkLmjcsg2uismBbUUrd0nv6YujY1IehLK4UVAn8U9OOy2R1Hae/P4OfkUbR0gC
         eVe0HsAAt4i06px+SqAq2u0SVx4vnv9fGdz9+Imw8SZLsVSRfUr2xi7MqLgRmTYEmRJp
         /GORyn9dYoBTUAhDyjeV6DB8tkm10B8ENTpBe2CzKLIQz0uzLjtD1ckcGdoZcHr5a+Xo
         n4szxKCHNp/pWVmxQ0pecamxAD0xqif7Rnny6/yL4h1raBVq0GdW0bLJxLLNITV/z98C
         n5zw==
X-Forwarded-Encrypted: i=1; AL+hErEvSqlvP9/81igOmq52kT2M3MJeZ2z8JmDQRLlBt7HTG0WmHNiFurW95rPckSn01I2YjySc5lwcEp2UPg==@vger.kernel.org
X-Gm-Message-State: AB4q+uEx7whNBS0l66Uz6W53zbiF/tr7HoNvORz0Mt2HxJJzOmMTRjnO
	ZBPqaMBLR8fzaHmj05St5PxxDAWm62fDZ+l5ynimfB2Q2b54k8TpnKogxtKyRfQRxZk=
X-Gm-Gg: AZFdTZexqP6++wfspg5PQC2G1byyhLYRWPsT7WpfKvZQFaSu1LXortEM+KvbKuReOWK
	mPQCpAT0ooFKARwda4BE2O+ncI6SHBH98cm/vIqpJMC0ML3vCYMGxwy89CNkEf+MCV7ZFIUGkdu
	L1RKJkPsh3pnFTZjruiaXoZL/fysu1hHltHeIr96xa+HH1DDoORBcTAewZ20aJdVeg3qM/TWID6
	ah9im86oeRZQ2XbzDpBvVhptCN8EZmwGhPHqAv89Sg0CuAkPmt+3ezXMDXW85l9sm26jc2zXkIy
	JwywqIp0PiSxNvsqQkXZSWY8CC2DDO7zc7FGG1hJR7aNh062v1dDoGdFIT2VHXmOSDomzKtDOqp
	K/ajapHY4Mk22JG1EdLFky7tjsj3Jd4jY5peZ/yrOY/I5wXMPuF0Aggx541SlG0zOohtrml4LZw
	kwysRnMKJ8b3CsMeLJLAETheCdFemfECirdQy/ETojhtcUPwLykwo4bWjmZ9dHEV+Qxv4oyePrT
	SabTJSOMgNgBZOhNqgcxtkzPA2qjDDAOFZQNdBnNok8zTadtIdWwKd5ezGpNRh3rx9CPwT62j07
	fR5/aAvR55eSLlJlUm7LwITE2x6ofH/U0fE9TXDbGaAKuuaLWroWjCVS58c=
X-Received: by 2002:a05:6000:144b:b0:4f1:53b3:7130 with SMTP id ffacd0b85a97d-4f153b373a8mr19183746f8f.41.1798471858521;
        Mon, 28 Dec 2026 07:30:58 -0800 (PST)
Received: from linaro.org ([2a02:2454:ff25:4f10:b72d:660:bf6:9ca6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f01653ea71sm41948897f8f.13.2026.12.28.07.30.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 07:30:58 -0800 (PST)
Date: Mon, 28 Dec 2026 16:30:56 +0100
From: Stephan Gerhold <stephan.gerhold@linaro.org>
To: sashiko-reviews@lists.linux.dev
Cc: linux-arm-msm@vger.kernel.org, linux-sound@vger.kernel.org,
	devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
Subject: Re: [PATCH 7/7] ASoC: qcom: Add MDM9607 machine driver
Message-ID: <azKAsACC8SE8vqui@linaro.org>
References: <20261228-qdsp6-pcm-v1-0-27884c52e380@linaro.org>
 <20261228-qdsp6-pcm-v1-7-27884c52e380@linaro.org>
 <sashiko-outbox-290570@kernel.org>
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-290570@kernel.org>

On Mon, Dec 28, 2026 at 03:07:11PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] ASoC: qcom: mdm9607: unbounded channels in
>   mdm9607_be_hw_params_fixup()
> - [Medium] ASoC: qcom: mdm9607: skipped IOMUX programming on card rebind
> --
> 
> commit 47d00769f0e3a0a98048a0ef4851f50b23ea46c4
> Author: Stephan Gerhold <stephan.gerhold@linaro.org>
> 
> ASoC: qcom: Add MDM9607 machine driver
> 
> This commit adds an ASoC machine driver for Qualcomm MDM9607 boards using
> QDSP6 and the primary PCM interface, configuring TDM slots from DT, routing
> the I/O mux, and deriving the shared bit clock for playback and capture.
> 
> > diff --git a/sound/soc/qcom/mdm9607.c b/sound/soc/qcom/mdm9607.c
> > new file mode 100644
> > index 0000000000000..a73ebe8be3720
> > --- /dev/null
> > +++ b/sound/soc/qcom/mdm9607.c
> 
> [ ... ]
> 
> > +static int mdm9607_be_hw_params_fixup(struct snd_soc_pcm_runtime *rtd,
> > +				      struct snd_pcm_hw_params *params)
> > +{
> > +	struct snd_interval *channels = hw_param_interval(params, SNDRV_PCM_HW_PARAM_CHANNELS);
> > +	struct snd_interval *rate = hw_param_interval(params, SNDRV_PCM_HW_PARAM_RATE);
> > +	struct snd_mask *fmt = hw_param_mask(params, SNDRV_PCM_HW_PARAM_FORMAT);
> > +	struct snd_soc_dai *cpu_dai = snd_soc_rtd_to_cpu(rtd, 0);
> > +	unsigned int num_channels;
> > +
> > +	switch (cpu_dai->id) {
> > +	case PRIMARY_PCM_RX:
> > +		num_channels = mdm9607_dai_tdm_num_slots(cpu_dai, SNDRV_PCM_STREAM_PLAYBACK);
> > +		break;
> > +	case PRIMARY_PCM_TX:
> > +		num_channels = mdm9607_dai_tdm_num_slots(cpu_dai, SNDRV_PCM_STREAM_CAPTURE);
> > +		break;
> > +	default:
> > +		return -EINVAL;
> > +	}
> > +
> > +	rate->min = rate->max = MDM9607_PCM_RATE;
> > +	channels->min = channels->max = num_channels;
> 
> [Severity: Medium]
> Can this force an unsupported channel count onto the backend when a board DT
> omits explicit TDM slot masks?
> 
> When neither dai-tdm-slot-tx-mask nor dai-tdm-slot-rx-mask is set in DT,
> snd_soc_xlate_tdm_slot_mask() sets all bits up to slots (8 or 16).  Setting
> channels->min and channels->max to hweight32() of that mask then causes
> q6pcm_hw_params() to fail with -EINVAL because q6afe_pcm_cfg.slot_mapping
> only supports up to 4 channels.
> 
> Similarly, if DT specifies only the opposite direction's mask,
> snd_soc_xlate_tdm_slot_mask() leaves the active stream mask at 0, which sets
> channels to 0 and passes it into codec hw_params() before q6pcm_hw_params()
> rejects it.
> 

These configurations are invalid, so I don't think it matters much when
or where we return an error, as long as there is a safe error reported
(which is the case in hw_params() already). I could fill the machine
driver with lots of extra validations, but that would just end up taking
over the responsibilities of the ASoC core / DAI driver, which already
specify those constraints. I would leave this as-is.

> [ ... ]
> 
> > +static int mdm9607_pcm_init(struct snd_soc_pcm_runtime *rtd)
> > +{
> > +	struct mdm9607_data *data = snd_soc_card_get_drvdata(rtd->card);
> > +	struct qcom_snd_tdm_slot_cfg cpu_cfg, codec_cfg;
> > +	struct snd_soc_dai *codec_dai;
> > +	unsigned int bclk;
> > +	int i, ret;
> 
> [ ... ]
> 
> > +	bclk = MDM9607_PCM_RATE * cpu_cfg.slots * cpu_cfg.slot_width;
> > +	if (!data->bclk) {
> > +		data->bclk = bclk;
> > +		/* Route the primary interface to PCM and the TLMM pins */
> > +		writel(MODE_MUXSEL_PCM, data->iomux + LPAIF_PRI_MODE_MUXSEL);
> > +		writel(SPKR_CTL_TLMM_SCLK_EN, data->iomux + LPAIF_SPKR_CTL);
> > +	} else if (bclk != data->bclk) {
> > +		return dev_err_probe(rtd->dev, -EINVAL, "Inconsistent PCM bit clock rates\n");
> > +	}
> 
> [Severity: Medium]
> Will gating the IOMUX writes on !data->bclk skip restoring PCM routing when
> the card rebinds?
> 
> When a bound component unregisters, such as during a QDSP6 subsystem restart,
> snd_soc_component_unregister_unlocked() calls snd_soc_card_unbind(card, true)
> without reprobing the mdm9607 platform device, leaving data->bclk non-zero.
> On snd_soc_card_rebind() -> mdm9607_pcm_init(), both writel() calls are
> skipped, leaving primary PCM routing unconfigured if the LPASS registers were
> reset.  Writing these idempotent IOMUX registers unconditionally (as
> apq8016_dai_init() does) or clearing data->bclk on card unbind would avoid
> this.
> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261228-qdsp6-pcm-v1-0-27884c52e380@linaro.org?part=7

I don't think the IOMUX registers ever lose state, but I'll change it to
do the register writes unconditionally in v2 just because the code for
that is actually a bit simpler.

Thanks,
Stephan
