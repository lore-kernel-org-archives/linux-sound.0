Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796287916;
	b=0nRzJyNHke6BMQFvL9WCkMl6rqCYAPHWStnn8KSRX2WcxlpdZRtLE04MF1suwK/Rfa/h
	 YG3h5vxIarW4fAt0eeulLRPoUAy5zDgIF5aY0QrUuDvIHP/pvRw30PckJl32kf4dbgIiB
	 NoYg35YauT7O1goVwuSTbxrKTpitlsksjmJcjS72uJTAh9igRaGtzxENTZib1Sy0ZkDcs
	 xksvqV2I750EwHxW3KkxjI+tTOt/KjBS++Z7eO5FVd7wNOVvgBKFRYDGHOZBWGACupLUk
	 wlDUFR/wlvfywRcTruGfdLqGrhGg6aNvgL6MOE2gWJQy+WOwhEd+pVc9wDLcWlyk1Sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796287916;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=1fOmzXn3u9zo0sna15AzAfOlCU75reFcJrhzZETswUk=;
	b=gi0ia/0uWZurtdCWufIcIu1ZyrbeDb3oiFCjiAFP1dfm39vRMC8FeU5dtAiVHBlVZ3KS
	 Qyk+EY9XjIbT7aPFy27lcBz75tSjddbu+sh8au4KABrGlE/zB+ZFRWqBwzBfo/VKv/fS8
	 gmWVjHsEwQZKIZa2zS9JM4WL/qKCFDU9D/w0GZXqbH7wCFWCm6XBvGvxk/SBrSc0MFYcd
	 7bPKyCvXn5xwNnGKEEUZ86yMhKastC6KySZCZAxDYpNX3yIC7lvlzJp6L3/IpxTQ1C0jP
	 /YWQUG7wp7+jo+1qsOtgSNSei6w5TdwLZjmJyOSjMP64OfsuRsfP8tIjhaUYDNEU8Xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amarulasolutions.com;
	spf=pass smtp.mailfrom=amarulasolutions.com;
	dkim=pass header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=GMNMLq7N;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAEB1606A689
	for <linux-sound@vger.kernel.org>; Thu,  3 Dec 2026 08:51:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BAEB1606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=GMNMLq7N
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bb702a7548so127004325e9.1
        for <linux-sound@vger.kernel.org>; Thu, 03 Dec 2026 00:51:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amarulasolutions.com; s=google; t=1796287914; x=1796892714; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1fOmzXn3u9zo0sna15AzAfOlCU75reFcJrhzZETswUk=;
        b=GMNMLq7Nd1jtcylBxWAjqPddf1QJXvn6dPn1w6qO4OdgwO3oyvQ62/dl6+8mo8EUSD
         L1SNlbmluFWW7RUzVhWwH4IChF8sT7M7y3vofBZswtssdO5x3kWYQ2k3vyr+g5umBRnk
         f71V0d4Oa7z8LPOkck41tKf+tpGyy+LrwY1Qk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796287914; x=1796892714;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1fOmzXn3u9zo0sna15AzAfOlCU75reFcJrhzZETswUk=;
        b=dkVEscqPkb+iEoF4YbeGWZSoSpHPQx/ourjZ8bMNU6AHm7O2CAQdXa9tfhAY6odVrO
         9JD53eJyCQys1iiZix4O96zbBZPUniyOcTVV5jvCpbV6Z88XmTRDidoT0WZuI6b50lhR
         OHH7ScsxFAE7iBFOJCEVW8M/p8y/jrOedid+lt764pufSrNk1OCAI5ULHY7wlRcTEm0S
         eJebxxPZxVphhZVXGhVBbfmZPUqth4z5vUOsx9Pd41lrjiHiOUTS2QEBAkLOUsX75szG
         IK4smP0CnxyUqtPMJR+vV/vdDR22PEBIj6yKp/AK7n5Ljt1cAf3QS5CO7Qp7X1PXrGPu
         z8Jg==
X-Forwarded-Encrypted: i=1; AL+hErHHe+o763UeB9AjZeKcU79EDV1LqyjDZn9Yy6oR/gaIsKrv6/ndNQFHFBFX64FBMiRXGpCBYyJP1wjENw==@vger.kernel.org
X-Gm-Message-State: APuU4Z9u803hzewY13tqboVoZ/VaodGT7MLI4ISoK0crSoM6BjhTsOLh
	FJNgj5336fUYziaX/+MHTKVpqGE4H6fcN/CHEJA6JAvnVbQDU/PytT+xdGZYzNjfYUs=
X-Gm-Gg: AZFdTZftAkxxc87UaB/jw5Np4H8tFmn/97lxE0SXtM6YwDhdsHCmV92NdSjieploor9
	tPtPVtEiHmECSfqc4I02zkUQ6fgscKYscbC0hbRSQ8Av2udi41ec0D25nbaggDDSKDlAGcuphAc
	Rd8PaCPs2NoGAuocs2V2PedKaRnClR4yxva0Wl633aSSrwh87VL7DlAaoMe2O5QKEw+vOXf6TTW
	478QgpeTJT/y33mCdVXTi7+c6oJl5thjKXuN309S5US2uz7tZe+/9wTcFUdOdzw/1eglUBpDClx
	kLQegpRXN2FDlILBvo1Y6Hum4oenEPRKbR7NkTLQJy2uypmr1YeTZLbYhWsYY53pSGFc3qHeqs+
	dXjd49xry42miJ9jwIdQaA+GVgqOdCKvBtqeAR1guX/pIUqqU3Jr85S8NnOMIm6Oz0fp0xs5ZHM
	QftgWxIvqTezLvvBx2sw0jc5alFJU5HWejjER9FIArzwLPwnC/kDvTyszF2K2TpZ2uQHOV41TEM
	FBcgOSp161AfeX9NnYIsnDOOnN1+WgdQwiSW4zKVyBcp9HCdtZ4EHuYd4wLn+o7mAft/yCbI814
	PE1lQ4LhpqA38rAmva+GIOZGwmsNShH5+udDiqadh1V4R+/lWnXopD3veVp+McKYk9PXs55+PXw
	L8hcUIR5Ri1Y=
X-Received: by 2002:a05:600c:3ba5:b0:4b0:a307:46f8 with SMTP id 5b1f17b1804b1-4bb8880f29bmr928502315e9.10.1796287914240;
        Thu, 03 Dec 2026 00:51:54 -0800 (PST)
Received: from localhost (dynamic-2a00-1028-8382-0206-0000-0000-0000-0a68.ipv6.o2.cz. [2a00:1028:8382:206::a68])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe0055483sm59493485e9.6.2026.12.03.00.51.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 00:51:53 -0800 (PST)
From: =?utf-8?q?Roman_Smr=C5=BE?= <roman@amarulasolutions.com>
Date: Thu, 03 Dec 2026 09:51:30 +0100
Subject: [PATCH v3 3/5] ASoC: pcm179x: Add left-justified formats for
 pcm1792a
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261203-work-v3-3-e8a96f1c44e8@amarulasolutions.com>
References: <20261203-work-v3-0-e8a96f1c44e8@amarulasolutions.com>
In-Reply-To: <20261203-work-v3-0-e8a96f1c44e8@amarulasolutions.com>
To: Peter Rosin <peda@lysator.liu.se>, 
 =?utf-8?q?Martin_Povi=C5=A1er?= <povik+lin@cutebit.org>, 
 Lars-Peter Clausen <lars@metafoo.de>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Shenghao Ding <shenghao-ding@ti.com>, 
 Kevin Lu <kevin-lu@ti.com>, Baojun Xu <baojun.xu@ti.com>, 
 Sen Wang <sen@ti.com>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>
Cc: asahi@lists.linux.dev, linux-sound@vger.kernel.org, 
 patches@opensource.cirrus.com, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-amarula@amarulasolutions.com, 
 =?utf-8?q?Roman_Smr=C5=BE?= <roman@amarulasolutions.com>
X-Mailer: b4 0.16.0

The left-justified format is supported per the datasheet, but was
missing in the table.

Signed-off-by: Roman Smrž <roman@amarulasolutions.com>
---
 sound/soc/codecs/pcm179x.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/sound/soc/codecs/pcm179x.c b/sound/soc/codecs/pcm179x.c
index 31083b438b0d..559ecaa32f59 100644
--- a/sound/soc/codecs/pcm179x.c
+++ b/sound/soc/codecs/pcm179x.c
@@ -75,6 +75,8 @@ static const struct pcm179x_fmt_table pcm1792a_fmt[] = {
 	{ SND_SOC_DAIFMT_RIGHT_J, 16, 0 },
 	{ SND_SOC_DAIFMT_RIGHT_J, 24, 2 },
 	{ SND_SOC_DAIFMT_RIGHT_J, 32, 2 },
+	{ SND_SOC_DAIFMT_LEFT_J,  24, 3 },
+	{ SND_SOC_DAIFMT_LEFT_J,  32, 3 },
 	{ SND_SOC_DAIFMT_I2S,     16, 4 },
 	{ SND_SOC_DAIFMT_I2S,     24, 5 },
 	{ SND_SOC_DAIFMT_I2S,     32, 5 },
@@ -144,6 +146,7 @@ static int pcm179x_hw_params(struct snd_pcm_substream *substream,
 
 static const u64 pcm179x_selectable_formats =
 	SND_SOC_POSSIBLE_DAIFMT_I2S	|
+	SND_SOC_POSSIBLE_DAIFMT_LEFT_J  |
 	SND_SOC_POSSIBLE_DAIFMT_RIGHT_J;
 
 static const struct snd_soc_dai_ops pcm179x_dai_ops = {

-- 
2.56.1

