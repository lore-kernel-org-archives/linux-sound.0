Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.129.254.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796177255;
	b=yTJL5KLjYRaTwIUip5xYlW3z0oY6bSJXo17MCU9DF1lcnY4g+H/NVhVsX+v9AOb/GuPn
	 OV0ECF8SPw3BKa5L7z7RkqA4HFM+01Ik4jZEKa9nn73PAuAFD8rDF3a3F4X33sAvLRwyU
	 x0ksnxIR25jLL4HC1X1aY4PFjzirfmJuvrHhYjMq3J2La8F+6Hw+dzAZj/qyDdnaL6627
	 hRFQNH6AskSaY8uTlMWLqu/B+EnDLSkGLP5WVNfBch6XYxr5t9LcX/qdwsYwf/cLYmpDN
	 P7QBpfrCjfy8G2/QouqAcZ3kz+d7iReTSHtymGlIvHbImSnCHm1X7MZnVvHgJ+0EuBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796177255;
	h=DMARC-Filter:Received:From:To:Cc:References:In-Reply-To:Subject:Date:
	 Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:Thread-Index:Content-Language:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=BsKa/PhsVScPixURReq/eFB3dJ0j1HQvORSaGaAWkS8=;
	b=IHS8dYsJtffJYDg4gmpgVSYMO6hfegJcJgDME1F/DyF1iFduIpsJnkBWMNw8SPU9byr4
	 hF8l1XYaXn8BcHq8Al45RS+Nam+1NXAz9X2WkfhluR4xzjbS2LS9skV7lrafjGMeH1sHh
	 xkwWQV1TwEk95LBnX+Fj8sDkKTugJN7pjLdObXjE/7iLM2hBtNOHuUOeXTN6OZc7sGsMi
	 vQZaPXiRe6XlMxoeEBbp1BN6aL5onejaR/VNqrkoRJBWGMe9zV+IVXHBxqSgl+Q5CfMHX
	 gWdYVszhStk44w9YEjobBSQm7G8aD9TMkYnTfmFMdTLI6zl0RYbm8ox23IZJKsboyQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=senarytech.com;
	spf=pass smtp.mailfrom=senarytech.com;
	dkim=pass header.d=senarytech.com header.i=@senarytech.com header.a=rsa-sha256 header.s=default header.b=X7JAUJCw;
	arc=none smtp.remote-ip=103.129.254.118
Received: from mail-m254118.xmail.netease.com (mail-m254118.xmail.netease.com [103.129.254.118])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEB8B606A31A
	for <linux-sound@vger.kernel.org>; Wed,  2 Dec 2026 02:07:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EEB8B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=senarytech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=senarytech.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=senarytech.com header.i=@senarytech.com header.a=rsa-sha256 header.s=default header.b=X7JAUJCw
Received: from Wangqianghua (unknown [27.38.136.176])
	by smtp.qiye.163.com (Hmail) with ESMTP id 56bfef281;
	Wed, 2 Dec 2026 10:07:23 +0800 (GMT+08:00)
From: <qianghua.wang@senarytech.com>
To: "'Pierre-Louis Bossart'" <pierre-louis.bossart@linux.dev>,
	"'Mark Brown'" <broonie@kernel.org>
Cc: <linux-sound@vger.kernel.org>,
	<alsa-devel@alsa-project.org>,
	"'Liam Girdwood'" <lgirdwood@gmail.com>,
	"'Jaroslav Kysela'" <perex@perex.cz>,
	"'Takashi Iwai'" <tiwai@suse.com>,
	"'Cezary Rojewski'" <cezary.rojewski@intel.com>,
	"'Peter Ujfalusi'" <peter.ujfalusi@linux.intel.com>,
	"'Kai Vehmanen'" <kai.vehmanen@linux.intel.com>,
	"'bo liu'" <bo.liu@senarytech.com>
References: <20261201025636.60506-1-qianghua.wang@senarytech.com> <20261201025636.60506-2-qianghua.wang@senarytech.com> <59f99b1e-b1c5-4953-aab5-c6eb3e869f80@linux.dev>
In-Reply-To: <59f99b1e-b1c5-4953-aab5-c6eb3e869f80@linux.dev>
Subject: repl: [PATCH v2 1/3] ASoC: codecs: add SN622x SDCA SoundWire codec support
Date: Wed, 2 Dec 2026 10:07:24 +0800
Message-ID: <00e901dd8201$e03b6530$a0b22f90$@senarytech.com>
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain;
	charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Mailer: Microsoft Outlook 16.0
Thread-Index: Ad2CAd8RU2/qNxHIQYq9n+ts68uhSA==
Content-Language: zh-cn
X-HM-Tid: 0aa23481abab09d8kunmf09be774dad760
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaQk1PVhlJSE0dH0lPSUNMGFYVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlJTFVIQ1VKSE1VSkxNWVdZFhoPEhUdFFlBWU9LSFVCQk
	lOS1VKS0tVSkJLQlkG
DKIM-Signature: a=rsa-sha256;
	b=X7JAUJCwJLdozH2c5NDbC1CAp8xpNjLykhwRUlMA/Eb0QS37Zjeo6zZfVBDbgtEu1eg4PZpLIDKHSqyj13eLkWwm9S7J4mwvXLMCOQFHquRseHNJRa3bphkd0k7d9qFs5Ffmihgu0r3MCx5FfmNd7XBBl5m2nITKqTzP8hhDyGc=; c=relaxed/relaxed; s=default; d=senarytech.com; v=1;
	bh=BsKa/PhsVScPixURReq/eFB3dJ0j1HQvORSaGaAWkS8=;
	h=date:mime-version:subject:message-id:from;

Hi Bossart:
	Thanks =E2=80=94 agreed the SN622x driver repeated too much of the =
SN624x SDCA scaffolding.
SN6220/SN6224 and SN624x are different codecs (622x: speaker + DMIC =
only, no jack; 624x: jack + speaker + DMIC). They stay as separate =
drivers; we are not merging them.
Next revision we will add a small senary-sdca-sdw-common helper layer =
and refactor SN622x onto it. SN624x will stay unchanged in that series =
so we do not need to re-test 624x; migrating 624x to the same helpers =
can be a follow-up if you want.

SN622x also picks up the review fixes (MBQ, re-attach io_init, =
bus_recover, PM, etc.).

Thanks,
Qianghua

-----Original-----
From: Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>=20
Sent: 1:27 12/2 2026
To: Qianghua Wang <qianghua.wang@senarytech.com>; Mark Brown =
<broonie@kernel.org>
Cc: linux-sound@vger.kernel.org; alsa-devel@alsa-project.org; Liam =
Girdwood <lgirdwood@gmail.com>; Jaroslav Kysela <perex@perex.cz>; =
Takashi Iwai <tiwai@suse.com>; Cezary Rojewski =
<cezary.rojewski@intel.com>; Peter Ujfalusi =
<peter.ujfalusi@linux.intel.com>; Kai Vehmanen =
<kai.vehmanen@linux.intel.com>; bo liu <bo.liu@senarytech.com>
Subject: Re: [PATCH v2 1/3] ASoC: codecs: add SN622x SDCA SoundWire =
codec support



On 12/1/26 3:56 AM, Qianghua Wang wrote:
> Add the snd-soc-sn622x-sdca SoundWire codec driver for Senary SN6220=20
> and
> SN6224 SDCA devices (speaker SmartAmp + internal DMIC; no headset jack =

> on the codec; HP/SPK analog mux is board-level).
>=20
> PDE and FU paths follow the SN624x SDCA pattern (sdca_asoc, DAPM =
widgets).
> Bring-up only registers stay as small OEM fallbacks when ACPI init=20
> tables are absent; there are no debug mixer controls.
>=20
> Signed-off-by: Qianghua Wang <qianghua.wang@senarytech.com>

a lot of the code is copy-pasted from sn624x-sdca-sdw.c, with only an =
s/642/622/ change and the jack support removed.

Can you extract common parts and limit the duplication? It'd make the =
code easier to review...


