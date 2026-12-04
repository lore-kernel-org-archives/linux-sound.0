Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796648159;
	b=WvC0wbhCmZRTpDiCqR4jlbW76xzDS6zyCwFsU0xzygqh1KCk2KRP3N6uLpIozuL4HipK
	 LkocvsKVaIctFS22r7GqVpb4T17yOuLsHmnPz2W+n+6yqDG7Goi81FdF27fsAh2XdDXiM
	 H20OE+UNvyLH5uN0dBvh9zjlOBsVsAbgA/+FQHz+uXDKgI3sdKfUWmSBGMFayVzf/PM2C
	 RVhkaNHwdvj0zuFnVwndhko+h0Vvj+6gte6xQoNgeZvigw4xc66Mx0gSNUuLMq2smqNCf
	 EhAdw8VkqiW9DDAAR57N0bKeYLZz6mRtJznn8jWiI5jSeIznjLc343IMEl/opQa3Qvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796648159;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=jMQbsE30IM/OMjtC4Z9HcZe2BPJdfRP5rI51q6/+Aac=;
	b=l2XTsIaDdowSx1iVvFUGBGs1w44rR/Ke0/YhdoNTEHT7sQ586kpVzPsGrCBQT32sRt1T
	 h4lo7wzvCpbkhBJCCneeVkeV2mhCohuluy15Tu0nXowtNVjEEki2c2gTSh9RttuAWrYPY
	 9Q4jmgtLUIECIsX9vHVce0MH7kwsVsOXf9R0ygGjA8fW9YZJJeX7XGBzljzWhcE9X8f2P
	 lb6eMdhgLnb/ZjIRuc4oHDuRQAbNXZ971W1hCtXC0/d5tW+ANO5wLmM5Jr2iN97ZTZlyP
	 IFVrN1Sw2dQznVlphzsSOUqxwU1cf0nHspZX9XqlliaAn3ym5tqkKBpDWLcFGW+XjsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N+xPm1YQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 152EE606A31D
	for <linux-sound@vger.kernel.org>; Mon,  7 Dec 2026 12:55:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N+xPm1YQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 190E21F00936;
	Mon,  7 Dec 2026 12:55:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796648158;
	bh=jMQbsE30IM/OMjtC4Z9HcZe2BPJdfRP5rI51q6/+Aac=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=N+xPm1YQ1jD/O9Oo2pvAkDzHVtumy2plDxlZPHeFh40PXht4YZ/4dHc6IDAPxt0/X
	 5gER/F3uFlbl3Otnqd4vDQdz/nHUzmFusYHOMwmxTnC+6+xBbqsFc2SSUkNvKfOy5P
	 3Zrj4qszLh8hzkdMo4/1o/aEGBEnso9q9Wpx0z5SH/paHRlFFHIa9Bob5jVU+o4ysW
	 PDDfyH7ecFeLYWnRvGB/ByX4sWcp0pb8UlcIA7aFcveFVE1yeL86JPOszj8Q0dzs5K
	 qfw/swh77u8kY6Q+DFPqxckYZqdTcViWbGow49QVaxRiCVzB2WkwVT+PhH1XxyuAKu
	 ckrsf6PQp9TZA==
From: Mark Brown <broonie@kernel.org>
To: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Cc: ckeepax@opensource.cirrus.com, mstrozek@opensource.cirrus.com, 
 yung-chuan.liao@linux.intel.com, pierre-louis.bossart@linux.dev, 
 lgirdwood@gmail.com, perex@perex.cz, tiwai@suse.com, 
 linux-sound@vger.kernel.org, patches@opensource.cirrus.com
In-Reply-To: <20261201100633.26684-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261201100633.26684-1-srinivas.kandagatla@oss.qualcomm.com>
Subject: Re: [PATCH v2] ASoC: SDCA: don't narrow DAI channels by port mask
 on DPCM BE links
Message-Id: <179640589968.164407.425274302771663910.b4-ty@b4>
Date: Fri, 04 Dec 2026 17:38:19 +0000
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
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1159; i=broonie@kernel.org;
 h=from:subject:message-id; bh=IPBp59FUagYrVx63NYD9KlRtSLEynmLjaBzcAVMBMBU=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLLF1tzW1lu58E/rUeVDi6KOetp8f6hs33s2OKlK1y80x
 WTyOrvkjlIWBjEuBlkxRZa4LO6X9SWv1/AdXNgGM4eVCWQIAxenAEzEcg4jw0m5jO3RHS+8bF3v
 O175v4NF6gKv1xZZq/eObH8E8s8muzH895Bzajl75PkRlR5hw+DTv2p11BWNfE+5l/o71QVPTOt
 jAwA=
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Tue, 01 Dec 2026 10:06:33 +0000, Srinivas Kandagatla wrote:
> ASoC: SDCA: don't narrow DAI channels by port mask on DPCM BE links

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/1] ASoC: SDCA: don't narrow DAI channels by port mask on DPCM BE links
      https://git.kernel.org/broonie/sound/c/54fcd3c34848

All being well this means that it will be integrated into the linux-next
tree (usually sometime in the next 24 hours) and sent to Linus during
the next merge window (or sooner if it is a bug fix), however if
problems are discovered then the patch may be dropped or reverted.

You may get further e-mails resulting from automated or manual testing
and review of the tree, please engage with people reporting problems and
send followup patches addressing any issues that are reported if needed.

If any updates are required or you are submitting further changes they
should be sent as incremental updates against current git, existing
patches will not be replaced.

Please add any relevant lists and maintainers to the CCs when replying
to this mail.

Thanks,
Mark

