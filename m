Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797422289;
	b=R3t06+Wt7tjbjMm3K/aPKVTLYUBPOsY+00yaIIqZnpXJaeblQ/Vr28/+768+vLYt7J7d
	 1pA2JTX65XkxSK4ZfoOHPoFrO8OU4l4CU8Wy8gh2Mtx7yDZdkmxOGJuaRL4TT4WcBSoPo
	 3Dsj/aBHkmRnPQhaQVge1R1q0pezSUT9mFCkoMW0W/QwbQmuYnUKnAcaqM17tLeTDxfow
	 dfR5dhSzQL1P7Qa+eOKPh6lAZa+XncaR5iNVF0CL0tT6vdPJMKLevv5iR3e0kEF+rLajz
	 3soo60jKqvRz22hKVBrc9TInR2gf2P/ZpmKDl0vCfR8GfbU5Fk4c4IfOzi1LBo/jEuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797422289;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=fKLLNLDGO67brrA/tMCika5djs5/JOWwWOAg0jHU82I=;
	b=E1cA7GQHZZ778ouTMkcTxTR6T33qlApJAgg2mnHIedIY/vTGxuOrMzky0yCO99X48Czy
	 60hB0B9YA78QLUSLJtLsxOISQZwAMQaqIilkUuKmfAJtz7zhlh7qyBQ40wCVtZ8k3ur1T
	 CVP/V1ss2gaiTdjRXydWCW3SpGutpkwUxdLMaxH+zHxoGSOKWIsJHfJsR4GJu+vyXEdh9
	 x+BYs/5JaBkHZ1kgud0kv2YV/NCM0VCokmEpLLhTWGc13cyzKs5CFSQ3/UVLm0mbV1elr
	 u73Q6UPnldNHH3xRRC8809/w2S7BMtCYdvvZLtKKIsG7a9rhggqi80vAvrqwaejlQxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iDZVjfEN;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VsJpPGpV;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59613606A31D
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 11:58:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59613606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iDZVjfEN;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VsJpPGpV
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBbDkb088768
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 11:58:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=fKLLNLDGO67brrA/tMCika
	5djs5/JOWwWOAg0jHU82I=; b=iDZVjfENiOAjDXKNTwmmoDVW+jmXP0lc3L8NKq
	CLmwNYaQjDkhYqrD42dhCIckTJixmnsodK6iSHzver1P9bk0zeWDNF9xWCfW3rls
	KFfp+wnum6iHKkDdCbu25WkXFy452L24+QGTN7MrEyXyHznsoNeEWzQFye03TEY4
	xz9+BS6T/Y+iPpU57y9MYnxfQJykeRq3nu4ekNHoAwE8BQdNoDDeCL79S3AEyi8o
	N7XQDvn8ImItlXtGhZ+JTbwD0GN3+rGn9slqVlHAA51gzXIQ4dKvOGCwpDqt33qc
	FRaglSvcNXD0YsdOcPramSj+iBLStn30bUb7/YiyXecYxRmg==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkhcs2ghm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 11:58:08 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-536720195ebso4783421cf.1
        for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 03:58:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797422287; x=1798027087; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=fKLLNLDGO67brrA/tMCika5djs5/JOWwWOAg0jHU82I=;
        b=VsJpPGpVhwsdOv/vQqe8h6FnTZWq829pjrmMl6y5M8Es0Vt74CT535aQeiFgNr625j
         OZLXF9SUbfSoYvLYWTA6WTzl3nw0WbWXo0g1V4yGIJXXrkIWUtx1Gb1I9ZAG5gq/il8q
         TSXuLQ0AoLqICNqFGQbWXUHXp8f1GXgx6MTXu2H3GqI/MBUrBSQALFiK4SqWB9RIo67v
         si2KSpVEHmWF4PjAfJWJCwLxE9wz9xyRpceC+Srif3SapyRb20VNfSvaUkEZh4U5plU4
         VM1oZIwpLsLptBMEHfq8NsiOPzxsJoZrjEb8+tI1YJUHd1Xv4Z8hz7kvc3qcLf6O5p3t
         Ikxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797422287; x=1798027087;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=fKLLNLDGO67brrA/tMCika5djs5/JOWwWOAg0jHU82I=;
        b=d6C99ZQQZya0444Mf09mrCMPZdIBKob4cfpaQ2FUY67JQv79rHKGMFT0WCDzWszBTQ
         AzMukVIb53qSAIJnxWH+AIpxM7HJZR0i8hY7Ze7pp4iX/3b0sow+88kWtWGqgb1UXoKo
         OKalBWVfD6sAq6H1l/WgyCgU6f9+NRD41AVyZbv+kfPRIfD8F3NsjGxk5bU8eog8sCm/
         TWXtAVipi/w8xPz1msRNolcrgVfVEQrVjcqHNE6jXlKqxnyVB9R3g87k66kwj4zIBLeS
         1iqv0ItS7m0S9+396ZXMiNXzAqeD/M/Pg1VljyGi+ZRgLblDMxXWGtd/vBp2U3Uik7Gn
         E9YQ==
X-Gm-Message-State: AB4q+uHs9esgSvKzWcquSGuSCUCFgYV29tMOLtLCSVtpa7Sc79jO0T73
	VmAdKi79oTFoS67kjB0RHU7yXMW0zKG+EDW1qHw4/HFR3+QNrzixr+V654sVLp3eWd8K6MK47pT
	GlIp5YxHmfeo2spsXkrDmycbXdcck6bQYgBtPugc2RaKr3eQkZqHaX9LJVZ1XAbCZJI6OXprjfg
	==
X-Gm-Gg: AZFdTZdvPUreO+js5y8Ep83gGal2kxU5G7Y8HJ5EUAd4ApfjGG1Dc3lo7JkGo1r85va
	Qsb9G+nW42lLywU4I9YsUvBQibT6ob/b6Tx10FYK3bLIfUfbhykw0vGChAscYpRI+LYoMBi9mZh
	wFjs7jgqEGZp1qQy7eaK3jE4kFIX+bUJQYbGJC5IP3mPBd89J5Ac58MCygKKIWf6TCl+BH5Oud4
	49SyxAd1QXVkYTe2/MbtF1S6WLq3/9Xr/x4yj7uXZATGvuq+cvnEOmRTVD64CmZBEiC8NXAxg8t
	mn/GQoDudK4+eZiaHTjRp72vJq6B1db+iohLiVjeRzOVEAY1GC98UslnWBvbEKwCdzxYeT6TTa0
	cInsXq6zMGcdPSwx04wouVgT0R46ef/m8tfFvog9LfEa5+a29dU0hQzSBfx8nGtXJCLblLbFrp6
	3+Sr9AibkApyGue3tyHf0Okaz+CHuzNn0fntsxeW9alFqYz0Rl72lcnyQPLJqB4hmL+TZlRlJi
X-Received: by 2002:a05:622a:1aa2:b0:560:35c5:8e33 with SMTP id d75a77b69052e-5603dd1f741mr41297331cf.74.1797422287395;
        Wed, 16 Dec 2026 03:58:07 -0800 (PST)
X-Received: by 2002:a05:622a:1aa2:b0:560:35c5:8e33 with SMTP id d75a77b69052e-5603dd1f741mr41297081cf.74.1797422286756;
        Wed, 16 Dec 2026 03:58:06 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54040cbb2sm1150222e87.60.2026.12.16.03.58.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 03:58:05 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Subject: [PATCH 0/2] ASoC: codecs: wsa881x: fix the speaker volume
Date: Wed, 16 Dec 2026 13:58:00 +0200
Message-Id: <20261216-wsa881x-pa-gain-v1-0-4508f1e8322b@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAMh8ImsC/yXMMQ6DMAxA0asgz7WUBJFCr1IxuKmhZkhRDBQJc
 XdCGd/w/wbKSVjhUWyQeBGVb8ywtwLCh2LPKO9scMZ566zHn1Jd2xVHwp4kojFlKH1lGro3kKs
 xcSfr//hsL+v8GjhM5wb2/QDfZeo5cwAAAA==
X-Change-ID: 20261216-wsa881x-pa-gain-003c36509a79
To: Srinivas Kandagatla <srini@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>
Cc: linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1083;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=1M+wd/WROvHtr+3fg5J0Ypqn2kI/+8225GwexTV2gzw=;
 b=owGbwMvMwMXYbdNlx6SpcZXxtFoSQ7ZSzekz/dpHu50i7ifc4beaZffzh/aM4LlCrR8jcqd7v
 917p0m0k9GYhYGRi0FWTJHFp6Blasym5LAPO6bWwwxiZQKZwsDFKQATUbZk/yv4VSzd/fbeZy/0
 Eg3u1O28kihrv+Ysq+FeLrHdWwIrZa4UOnEnrzyx9burQMeUnjltgqGTttfI7dL32JPP5WTWcaM
 zTGev7dwpvhP1vLh5l58R2rwsMfFCSpqDpuqPrRL1n2S/PHaVdZgmKG36+fIno8NO665+LJr9JC
 r2RstO1xwGDe0tATMkRZ/wMSts59ztLctwV3RVWmgHRzDXh9mWFWe07CokZ/uZJdpa/3IJ3LVOL
 duvK5VZ9do+Xs8z340MWxasOGT7ieXC2f2FOWlfGm3d3B+dOHurM5y1b/0OhfrkL/K7A0S7k4Jj
 RB06Yh4/FJ3W/Sr1yaL6ObeeeH5yCp9bM9X+2cww1qfLAQ==
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=Y55tIReN c=1 sm=1 tr=0 ts=6b227cd0 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=Rri1VV9K1_fqJe9dvVoA:9 a=QEXdDO2ut3YA:10 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-ORIG-GUID: bP5V0MrIyaxSoKV9Vlicnm8BF6y2-1G0
X-Proofpoint-GUID: bP5V0MrIyaxSoKV9Vlicnm8BF6y2-1G0
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0NyBTYWx0ZWRfX/yqQZDaAJnmN
 ctfEoku9LP7MnI9589VCVd8cvQlv7rf4olrq8cWa/K/7CPqcpTE6PUe01LdTkE1nnwFb442jKfc
 hSutO/Naj3Xma9c3DT5QFmj9m4cCfGI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0NyBTYWx0ZWRfXwv+Bl5QNuoS4
 nDvOqt1igw7sTNbwOjZqp86iDV0vfhqWM4+DouxpO/PrfwfRHen3Z8dGepWxoqyOmN54JzLnfRn
 S7/GACgd9/jgufnfD+Y6aHqWjDv3IVb5vyG1fjVeM33ePb5Q18qv/bahdhtrEvnrIEMMnyNU7fp
 7hHQZP5LLel4P++W6bHxwawpAXtPIIrLmRGaKMqFfsRSBOGFhDkwWuxikGRF4Vi7JgcJMXNs07W
 RhqPRtmV6TFpnuPgJQpx5KuRSdt90q9d40OzJ/UA3m8mtfhZen8TOqfC6GteEb323BdlJQmIHv0
 hCK+VPPNA+nWmy/9oqS8C+uwVp8NZHUqYZEkBkgEluBZ36FVc22sWev0HZkOQhO5u3185pLeJtx
 oOUAycDWrO8viQ9SJG1gXgU+LPJi7p3J5Ehufj5Xz54JfmSUkaX2e4bBhWcRHFrv6bNf4S0W6GO
 741eem9ALqj4CE+B//w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 malwarescore=0 suspectscore=0 spamscore=0
 impostorscore=0 lowpriorityscore=0 adultscore=0 clxscore=1015 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160047

The volume set with "PA Volume" on the WSA881x amplifiers doesn't stick.
The power-up sequence of the speaker PA writes a fixed gain, so every
playback runs at 12 dB whatever was set, and the control reads back
12 dB afterwards. Reading the control while the amplifier is runtime
suspended fails with -EBUSY, as the register behind it isn't in the
register cache.

Tested on RB3 (WSA8810) and RB5 (WSA8815). On RB3 this needs the fixes
for the SoundWire link sent separately, or the amplifiers at times don't
attach after a resume at all.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
Dmitry Baryshkov (2):
      ASoC: codecs: wsa881x: keep SPKR_DRV_GAIN in the register cache
      ASoC: codecs: wsa881x: keep the PA gain across speaker power-up

 sound/soc/codecs/wsa881x.c | 45 +++++++++++++++++++++++++++++++--------------
 1 file changed, 31 insertions(+), 14 deletions(-)
---
base-commit: 25e3826fd0e2526f64bf8b664a2da5ea970c2ef0
change-id: 20261216-wsa881x-pa-gain-003c36509a79

Best regards,
--  
With best wishes
Dmitry

