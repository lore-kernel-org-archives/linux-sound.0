Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798054769;
	b=KlLsQDZT1RYBMeMTAuVvZci3Eqy7jGqC9IzrEfykgI9XUhZTptmZz4okp4ueLSKWaV1e
	 PitoR4OJygVsl6r6fkCZefgIwMHkiIv0tc6ASrKnokPhZvVYUyFWHEx2ZBnaHf3PlPC+w
	 WIAsbD3dHhjlrJBLecYCvYasz74ZzeKl+9l67aJuqpeG2ofha4XfVPoo6m7DpxM4Qwgr7
	 nItTmfWX8KiuMRZvsUWtcLLel1u33fhsshlMDAAU3wVaAzwmqrkKuUCgzN69s/+NguJO6
	 91MeEDN/5nYbodvNjHETNydLwyPHefk4Tn+N85rPlXn/FAMELlm2TsmcKNhqAvuFgkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798054769;
	h=Received:DKIM-Signature:Received:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=rab/JXfJ3CxAZ4079Q9r4BODXE91pyEPJNaN5QHPZYk=;
	b=zbz8aNLFzCdZmtihR3Z3q59/fn6pBm3cWASYC40Ei7qTiVYbcZorolYpfivOwqDEVpeR
	 WnV+Bm4nkaoCedfSfnSWVArFvcRTXsA038EOi4yYXGEHOpJ2QpROlin786EibfB/dm46I
	 BAUCjZ5nVVa5mVoIBK+NXOWlhW35slrGXdF5OdSLObRtOP2AMvyVS0tvQ1buFYvG3UZdW
	 nTr2WDqShHR9UoKYkll1wTzJUSsJ9oB6vjL3jFxzAqfd6ou+6sTaO6+Dj7e3imZVeINxJ
	 LYsRL047RMqfY1au/dkaTtlZsFCOfEjDYoh0WGNkhZW9ec8Y4do9DgV/O1UFJFscf1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Irhnwr0y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A730606A31A;
	Wed, 23 Dec 2026 19:39:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Irhnwr0y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CB2C21F000D9;
	Wed, 23 Dec 2026 19:39:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798054769;
	bh=rab/JXfJ3CxAZ4079Q9r4BODXE91pyEPJNaN5QHPZYk=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=Irhnwr0yx/jDHUkq2vOldXCkSl7vQG6XXee+aCgdo5pnTOSyYKZtHRpB5rfhuXheL
	 lRIJO8ZPWQu6iwVOO8GPdW6O+JdCT0R75IJCQSC5ACmySFZzZXzp/t98WfPCC1Uot8
	 bqk7JH/7Aq1DOnottS2O2m3L/UpGnzMJjHE9zDOeQPTUO9N1ZANm4Ffii8uhZMXa+R
	 62PR/COWmDbdO1TtmNp+KNbJDVyZF7q94cZmaV9VhPckvNRa7dXts8GQ0GRGgbXLUp
	 EdQc8ro1XRhXSufPkDMYEHmMi8FCijHmxoJeFGBmN/IqaAh8sRJ/fyDIaxP5KXLIoK
	 da5s/+LItBnZQ==
Received: from traversing.sirena.org.uk (localhost [IPv6:::1])
	by traversing.sirena.org.uk (Postfix) with ESMTP id B061B3B67E64;
	Wed, 23 Dec 2026 19:39:26 +0000 (GMT)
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
Subject: Re: [PATCH v3] ASoC: tac5xx2-sdw: use raw regmap for ACPI
 init-table writes
From: Mark Brown <broonie@kernel.org>
To: Niranjan H Y <niranjan.hy@ti.com>
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org, 
 broonie@kernel.org, ckeepax@opensource.cirrus.com, lgirdwood@gmail.com, 
 perex@perex.cz, tiwai@suse.com, cezary.rojewski@intel.com, 
 peter.ujfalusi@linux.intel.com, yung-chuan.liao@linux.intel.com, 
 kai.vehmanen@linux.intel.com, pierre-louis.bossart@linux.dev, 
 baojun.xu@ti.com, shenghao-ding@ti.com, sandeepk@ti.com, v-hampiholi@ti.com
In-Reply-To: <20261209084753.2533-1-niranjan.hy@ti.com>
References: <20261209084753.2533-1-niranjan.hy@ti.com>
Date: Wed, 23 Dec 2026 19:39:26 +0000
Message-Id: <179805476602.962067.10606891622602902026.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1087; i=broonie@kernel.org;
 h=from:subject:message-id; bh=JfhJi6EZ8rKSSJsL/H2Y3ukNMu4bm0FK2Cpocadu9A0=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLJ1lPNerT6Q5/h2/k/2L7Oudl4odVjZybGkl61jxTmjZ
 ycPvj1p2FHKwiDGxSArpsgSl8X9sr7k9Rq+gwvbYOawMoEMYeDiFICJeAszMnz88EjIoPpN3lXm
 1pzJX8OdbjGp2IesqTRwWnnQj0VQ5hcjw8KyQAUvn40frDneiZwIl/4abF5ioZJTZvr/vOH1KUe
 UWAA=
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

> The ACPI function init-table uses paired 8-bit entries: a write to
> SDW_SDCA_MBQ_CTL(reg) for the high byte followed by a write to reg
> for the low byte. Using the MBQ regmap for these writes corrupts the
> high byte because the second (low-byte) entry triggers MBQ sequencing
> which overwrites MBQ_CTL with (u8_val >> 8) = 0x00.

> @@ -1824,7 +1628,7 @@ static int tac_io_init(struct device *dev, struct sdw_slave *slave, bool first)
>  	}
>  
>  	if (tac_dev->sm_func_data) {
> -		ret = sdca_regmap_write_init(dev, tac_dev->regmap,
> +		ret = sdca_regmap_write_init(dev, tac_dev->raw_regmap,
>  					     tac_dev->sm_func_data);

Now we're doing the raw_regmap init we're not guaranteed to have FU113
cached, this means that if we runtime suspend before something writes to
the register the control write will try to regmap_update_bits() and get
an error on the read. 

There were also a bunch of sashiko things that looked worth checking
out:

 https://sashiko.dev/#/message/20261209084753.2533-1-niranjan.hy@ti.com

-- 
Mark Brown <broonie@kernel.org>
