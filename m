Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796812826;
	b=OeNCnM22BDqC8AKl2DTodAF9lowZxeC8ZEEzM0giP+jsZBaLmy7eYALyXIoRNrdrjvtS
	 LlXNTMUK7tgvoAIhstt5i/yn+CwJGu2uQgDdJxjncbPxEY6gWQ6d1MdFlmC+bImcy3c9i
	 9xxESMnwmr7BYRIQQt4s+oSzndLqyzgwaNQmgYGFoQ89EZWNHBnH12P2BGii1EiCd2zsU
	 JKdcTfrty5/soqqsqzI0BDEseYhU0FPkxgiwTZquLTnUnlyZrPMZpd6I98rYc81iHpNJ+
	 PQgNrsoXdy/ibYnPZEE7Cqjvzih38wKj8YFpq0f4t86Q+65QcIsoAGGQRBv0jwRCmNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796812826;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=K8VKWdq6tsZ6hOcmuij2+wydsj0lhGcLn4CchHgHBNw=;
	b=cBZ3vWhxZtjd7Ab1XqxzoiKDOdVcSvA9n6HYUPGvXDsmC04JaxFOcs8EK7o9QQJnZLn5
	 BeZsgv08af7510JfN/D5qEufM+qitbj44hBEi1uRwfL6bXPm9LhQwgQlp09CUuxu14NGM
	 icmbg+EtnR7I3le6MRi3r5Gl+9IJ2qJSBezTwmE7sCRwde2HCPySxf5zICE5CeGpCbLQF
	 MhM3xswX+V2C6lfmTaMCzJX4CAzLoH32ozUIzqChqXPSgstoDpW7shUac2rA5XDGwNHsW
	 Xr/1h3OcHTZQD3FEAN4O0OJTl4mRt1NOIA+pSBPbaw22hjdXymexPPde7uAKLMdgnVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u46kLKR3;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55300606A696
	for <linux-sound@vger.kernel.org>; Wed,  9 Dec 2026 10:40:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55300606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u46kLKR3
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4c84abcb7bdso466392f8f.1
        for <linux-sound@vger.kernel.org>; Wed, 09 Dec 2026 02:40:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796812825; x=1797417625; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=K8VKWdq6tsZ6hOcmuij2+wydsj0lhGcLn4CchHgHBNw=;
        b=u46kLKR3DEgS7TCDYFHsg6/75DVBxQKyvmNfyklXBwxwVPsI01ejIJWrtUX5erzuFV
         dei361BUpb6m4cX3L+H4xd9kHiWnE8+9TiY8JpaDQFfeVNvH88NF+sR1iudCN56yY4S2
         QSQ1LbqHP3M95FewSKC9Z8eSC6udLPzDnWV65e3HEorgpiUELPW1BvaDvfO0/g9a9y4w
         RWCu5GkBZr3jQHl2H0OnhVVeVe9/KFPx91DDp3VlZje6VoT4XBERy6BzU5c+pSgfmoE7
         0tWCR+eUtEvJ5GGPvtw723UnaFKm9y30ibujUIRHfhwkut/FM05Wa9Pb1OC00bhcaE/V
         6vvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796812825; x=1797417625;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=K8VKWdq6tsZ6hOcmuij2+wydsj0lhGcLn4CchHgHBNw=;
        b=rGKeUCU08vpuzvhG5utwGi6e4TvyeOpiLvNvbJU/LqnEkbVGXvpMa2e3y9Lpm+9JCt
         7/J66w07c3omLDV/Wm0kW2Ykr5J5t7fTL5yRZszPRmC/xRan1dEV5cO0/nzv/rvE66oa
         HiCq+iBT74MjxSOfx0ZhhVuf0WkSLzZ2rlEEftUizQ8fdDmNywfVr+eQ+T82QvuWfLoc
         GY2U+X7S90H0vu58vpuoxmXodfkTFi0tgZQiAOvlQAvAs+bx7N5t/Fi1J8Dyu7jbRhEd
         lrL3za1ubjVPq62RTeHYQsX2lB1qweHBj8Q6GbL2brAYtk4erSX+o80k3BxJzmcMppaW
         iP0A==
X-Forwarded-Encrypted: i=1; AL+hErFGUbJ4Up99rGXb40njgsWzbvf6QzEFOBCfR1kTbkMdK44aQ54Cw7Kxm2dDCNk/q1OXBdTXX8+O/6jwHw==@vger.kernel.org
X-Gm-Message-State: AB4q+uH6zBbAVXSTpALowKUUMk/aAPMTQTuDpqA+SqMbqg/vF1iviDzR
	6qhXRHMlqTzhSNsSpc4HgrjEA8PnEnRLSdSXYjR/jLoaatv+7B8yplAo
X-Gm-Gg: AZFdTZcOakBZFztou2LPqnhbm1vKNm5cr+GOk/0ceAh+QEfLVRCoRr1C/GTB/NU8Phg
	/HHnXEnVz55gOxRtZAbKVKKVpBPcvHgrOQTRrrpurHdRlzrhuygxF7qQ8gFgEWQTN+fXYOdDCYa
	UuDrRXJZgLl+BuYsjMpw/isjQpC9U1RynEXXd9FwZ4RaPAihM7B8ihG86QtGrlJO9C9CLPJPbZO
	F5CkrTB7/g0GrOTvnbWv30Gtdy0iWJl67NF9wVZnK8/s0CS445IvYhQuf0cGXPHZXj+W4ahciVj
	sslYms+JaOet+oisy66z+GWAzX2EWZE5YGvVjnhz7lotsFaqr4EgUtuwcp4yWCET7ugXJkXk02a
	5XcfS3GhLuFOb011PuLOe9CpgyXYDMGrzObkoRfGUKKb5jq+v+ASO/XNhg4co38b4StfxlYl/Zr
	EUBdYM80Jb6TChqeCGPj6BVLtkWvcJNpJjoKVNGaRv0XafFwj1/iJ1ft/VXucLlboejg4/1ry0F
	lEVBn4eQ6CURFKNGtRCG7Fb2tAQIvQ9/OWRouN5b+D6fafIjjyHwXrhzcuPcOKzU1doE/bNUsjB
	gWE1VPY8EMHYtrCMILPRSNw3rBpaNEgDXMtjsHKwvjq9yQOgMu0e6WOp528ekAsckONXsxeCAYU
	FYBeOl5PUNmugljmhs8wNoA6w8KoxcntHQ7zaVZuGVhSvu0PqrXFPFYNjmI2KxvcklT40nRfRqj
	Kc+XIwi3BlpyqMw9hG2VATtdwJw+Kyif0M9dTDWVCdcf+zNvml51wS7lSOQTtvNAlkCs+F7igKr
	czmymto+GbHHPMKpZNqSxzjh/V/uG6Sx4ywV4Ar
X-Received: by 2002:a05:6000:2997:10b0:48e:7508:bc12 with SMTP id ffacd0b85a97d-4e045b74daamr3324953f8f.10.1796812824566;
        Wed, 09 Dec 2026 02:40:24 -0800 (PST)
Received: from px13.tail3a7e86.ts.net (91-201-161-69.ip4.as24916.net. [91.201.161.69])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e029007665sm5811042f8f.38.2026.12.09.02.40.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 02:40:24 -0800 (PST)
From: Lee Mann <leepaulmann@gmail.com>
To: Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
	Matthew Schwartz <matthew.schwartz@linux.dev>,
	Mark Brown <broonie@kernel.org>,
	Niranjan H Y <niranjan.hy@ti.com>,
	Baojun Xu <baojun.xu@ti.com>,
	Shenghao Ding <shenghao-ding@ti.com>,
	Sen Wang <sen@ti.com>,
	Kevin Lu <kevin-lu@ti.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Andrey Golovko <andrey.golovko@gmail.com>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/3] ASoC: tas2783-sdw: keep the volume settings across resets
Date: Wed,  9 Dec 2026 10:40:14 +0000
Message-ID: <20261209104014.24485-1-leepaulmann@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <c04f287c-f4d9-4633-925c-1010e0b91b17@linux.dev>
References: <c04f287c-f4d9-4633-925c-1010e0b91b17@linux.dev>
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Sun, 25 Oct 2026 at 21:54, Pierre-Louis Bossart wrote:
> let's move all the TI folks in the To: list to ask for feedback...
>
> My guess is that this inconsistency comes from the commit a3b0cd6 "ASoC:
> tas2783A: use custom firmware", which suggests the use of the same
> firmware as Windows - but guess what there's no regmap in Windows, is
> there? By allowing firmware to set volume levels by bypassing regmap,
> there's now an inconsistent state with what regmap and userspace think
> is the valid volume.
>
> Possible fixes:
> - make all registers touched by firmware volatile.
> - use regmap_write instead of sdw_nwrite_no_pm for configuration
> registers managed by regmap.
> - add checks to make sure sdw_write_no_pm is only used for e.g. memories
> supposed to contain DSP firmware.

Gentle ping on this one. The volume loss is unchanged in broonie/sound
for-7.4: tas_update_status() still drops the cache before
tas_io_init(), and nothing writes the two volume controls back. On an
ASUS ProArt PX13 with PipeWire at 53%, "Speaker Volume" reads 200
after s2idle instead of 167, so the first sound after resume plays at
full volume until the user changes it. With the stereo fix
(5310547c148b) now in for-7.4, this is the one speaker problem I know
of on this machine with a stock 7.4 kernel.

TI folks, could you give your view on Pierre's question? In particular:

- Is the AMP_LEVEL (and DVC) value in the firmware file the platform's
  tuned gain, which userspace should not change, or only a starting
  value that the "Amp Volume" control may override?
- Would you accept one of the fixes Pierre listed for the firmware
  writes to registers that regmap manages?

Matthew, do you plan to respin patch 1, or are you happy for me to
pick it up once there is a direction? Either way I can test on the
PX13 (two TAS2783 on one AMD ACP link).

Thanks,
Lee
