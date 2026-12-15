Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797341957;
	b=TOGHS/pYbzK60VGIl97FGVvStxkmV86HCEerRIIA6Qf/q68QbubFGLPDHcPyFVr4ORlF
	 8x36WDR6w4vN//Ncg7+yPfwSYKX/w4AP89QCPAlJIc9pCRdmRI+7XsEG/70Lt0CuDboNq
	 c6xabNkFc+jc1nSJULFWKard4FMs6wovwF3En/vRTDx32xLawAUBxvUaP3RA6asund/a1
	 S9gsdX7YR//Z5f5EBxZopfjhpmXHFehX8+BhxoL0hZJfNx3JQXJEiQ/BlXeOZsscVgVgD
	 lIgYTRcO3XF6ibTwPdaWTH05Aom6flPJ4tf4Cw8Ns5u4vtGRen6AYDhYz7sbuRzORug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797341957;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=OFtpAIQHJX5386Gp56+T6gcxnrVxqV5Tl12VMam12Oc=;
	b=ZCEngwy2h18z813b7Gzj/mKyg8/65SUtH0oi346uZ52QS6abNrVI1LKF6X/pC/1+ygvD
	 YPWSGB8lvr+fWBVDjWL5GcZmfeID3gB4YpGnnozm0oPAcACGHFVmvD4CNbYGnpnbNeguG
	 ADLGHUKYxyUp1xZue7yDvWrLLhUM9Nzacf6KDsWoU8+QsQWCH++WTL+zM8XaENZkDofsu
	 GijYQm+SabkSvPM/5+sDKXg2T5A04PhJrlqPM4bbuzycIEK/GVEOTBaG7qJFO5Lze9iug
	 eHRgd5F9+ERrvqAYZbk3FW0qYP1PPY3M0765TYZcSsb2bwooQmzcBF4scndKTSO6EpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BiDXOdPk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35977606A31F;
	Tue, 15 Dec 2026 13:39:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BiDXOdPk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B41AD1F01564;
	Tue, 15 Dec 2026 13:39:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797341957;
	bh=OFtpAIQHJX5386Gp56+T6gcxnrVxqV5Tl12VMam12Oc=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=BiDXOdPk/9Bth1T9wyJIBbEMM4yaDSJTXh9hDOBVrPuj/IN76IMRgIwDZ+IBW5SkC
	 k1in2WaeHUVbEFE9YHqykvx3QBomsIXgPDKQ1LIcyH5IAtYOtwnL5ArblI2pvyM1TE
	 NS0IruzLz9T9NfwlCmxY/KxV9pBh1NF3A0QBmmv9hxNiIJgFvv6zSlAjaa2cPtVwjO
	 OGdlKz9TeEoJovjT51kRYfxMPfs8P/GhZyy/mmbgUdTkkz5iYLP98Iak0rPjmB0qYu
	 sPleXqL2EjsXtPGSrPVUBl4VpJKk/9ETQsgq8azNI84qS3X5hs2pE4i0YZpWUwr90L
	 otAVgLje69Wig==
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v1] ASoC: sdca: enforce platform_max in q78_write
From: Mark Brown <broonie@kernel.org>
To: Niranjan H Y <niranjan.hy@ti.com>
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org, 
 broonie@kernel.org, ckeepax@opensource.cirrus.com, lgirdwood@gmail.com, 
 perex@perex.cz, tiwai@suse.com, cezary.rojewski@intel.com, 
 peter.ujfalusi@linux.intel.com, yung-chuan.liao@linux.intel.com, 
 kai.vehmanen@linux.intel.com, pierre-louis.bossart@linux.dev, 
 baojun.xu@ti.com, shenghao-ding@ti.com, sandeepk@ti.com, v-hampiholi@ti.com
In-Reply-To: <20261215091530.4750-1-niranjan.hy@ti.com>
References: <20261215091530.4750-1-niranjan.hy@ti.com>
Date: Tue, 15 Dec 2026 13:39:11 +0000
Message-Id: <179734195105.5619.15851033316964238070.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1220; i=broonie@kernel.org;
 h=from:subject:message-id; bh=oECi5QWhsoCeZ/d0h9oOGoBNW55Ga+7C5PSsJGcybtI=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLIVnf73/eLYKeAmerxBu/aExDXfjCCj/xOqVSL4vgtdX
 uoWb/Ooo5SFQYyLQVZMkSUui/tlfcnrNXwHF7bBzGFlAhnCwMUpABPJuMDIsNTFdpXdSvHQkBnC
 6bNX7Vl8qJynxmZ69Bu2eKP0CxM/KDP8U3ws9uue+fWQ36WpBz7/ne4suG41+7vkOWrFvbvvzjn
 ZzwsA
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

> q78_write() validates mixer writes against the full hardware range
> (mc->max - mc->min) but never checks mc->platform_max, so a
> machine-driver cap set via snd_soc_limit_volume() can be bypassed
> if raw ioctl is used skipping the .info callbacks. So add this
> check to return error.
> Add the same guard that soc_mixer_valid_ctl() already applies in
> snd_soc_put_volsw() - platform_max == 0 means not set, skip
> the check so there is no behaviour change for controls that do not
> use snd_soc_limit_volume()

> @@ -865,6 +865,9 @@ static int q78_write(struct snd_soc_component *component,
>  	if (val < 0 || val > mc->max - mc->min)
>  		return -EINVAL;
>  
> +	if (mc->platform_max && val > mc->platform_max)
> +		return -EINVAL;

This should ideally be in the caller so the limit is applied before the
value gets narrowed to an int from a long, though it's perfectly valid
ABI wise to do whatever so long as we end up in the valid range or error
out which we will.

We should also be validating before we write either side of a stereo
control, otherwise we might write the left channel then find the value
in the right channel is out of bounds.

-- 
Mark Brown <broonie@kernel.org>
