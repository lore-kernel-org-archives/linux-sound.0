Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796074268;
	b=u/hrPaD6bkdLLIPrREU1uDw0CReo+CSjPnB1atFj8UfyXE+yF/Q+pldfU+aGbla8qeqp
	 8/WuBFdwlcrARKt4bztdcgnCAoa8ASJiIiB721ZGpPQrjrCLQfBKuYuYLmbyvlxBhoRQq
	 klkPxWozlF+T45BTUdqzf21njKKhIlr4+Y/fc/l/hSJvDZ3Z2NEHqmmNw89XrCMoN7JB+
	 pldbaXvVQbbqPUtcHDHMzJr9WyF8MvC3YLBcdZOxGBHEAH8Z1BM0qIRamiA3keqW7/vIW
	 2gYRTUrAcmHU89Zqicu4vljq8L/0x67bjzFyjSVoWUIW1cyemcC2WJjqhIwfsA/uNcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796074268;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=yc045bsb0ARpDvnuw7dc0pQqaYYWLglq/FFF/oj2YxU=;
	b=s1Cy68YiM3Z7Wl1n001IbmLkK1eI73OLggtoVFAOVdX31hSNfafTYjCamXYJ9NRZZLIw
	 7aTgQxUjmP7HghB2iNmYLUUQsdCnhS76zujJLGMIudBjCiUN/HKvXPou5/7FaPI2u0ciD
	 e8Zjk3P+xlajCV5QuaaJH7v3CkcpV32x1YGNu5O9v7buIR7WrLt4s+emWbJsZcU0JX6AR
	 wbRm8QfgqXDYOKt9hIvw9NkZpRFPG6U7sIeEYm5O1VpZaeHFzTr42Kt9xHHdKtydb5YrO
	 3zYVUii7YvZwcm3HRWue9p2nPY+DllJbr/4awTMYM2Sn2OPzCcOxiQQqt9zCHsVI4iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NaYD5Rw4;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Lk1QrifI;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F1A5606A331
	for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 21:31:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F1A5606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NaYD5Rw4;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Lk1QrifI
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUKQBw44082920
	for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 21:31:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=yc045bsb0ARpDvnuw7dc0p
	QqaYYWLglq/FFF/oj2YxU=; b=NaYD5Rw4f8SOVavCTGMHZwwMHwC6gHsbp3Mmq3
	IHILo973xwSHEzRzNMetf8bMcxlofXCYZD6x0EvSNvFMfEWOvsIT73guEzZEoUFp
	r0H1BxRbsV3P3vveteNa+HpBIpRscB7oFINUY8Uo8S5iZrCvGfczjyQnoiWeFH68
	5xpnAoEtxI1kL1o9wbV7CLK1n257OkzCztNwiJmFdyinQ/hTrpMuOxkmf+pYUtUo
	UTY1a61illqnHWrzF9j9ta67Fxr6iIEP316N03zd4f4sxSYogouZOX/LECLTapLz
	tGX9OMkBpCMGlF+8iNBAv30oxtXDo3pdyQsxxZUNHFQfHAGg==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j98uda9be-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 21:31:06 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-383ec96a7deso12695570eec.1
        for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 13:31:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796074266; x=1796679066; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=yc045bsb0ARpDvnuw7dc0pQqaYYWLglq/FFF/oj2YxU=;
        b=Lk1QrifISQh64VGoTN12U2N9ODGiF3zB6v1g4JPfznl0sd8gaI0LRIP8cnhgPxKyvi
         JEks351V0SPuSImnsQoCOUw7YYvGXuFhU7gIbCMMwjCtR5KHuWIgVsegKvoGYtqtJK42
         wB90SPLaSnRRHdqroXMK6MAhoWyUao6TeQRCckjXxPGy6llU+1mDQUNcntL6mBEGQLHQ
         KNNJ8RbX+jt+73sUBTb6BZkg2pTUZXAhozsVEE+DZrfJZHbAmdGbKwx5TwMqmKTTzIMi
         B9uFsVBrmsJiOPnB9oG5K0w9CeMStscdSHex5CL+1vOVr9GnflabzF7BnNGxp1jufCnS
         XRTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796074266; x=1796679066;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=yc045bsb0ARpDvnuw7dc0pQqaYYWLglq/FFF/oj2YxU=;
        b=FEoHasTql+y6DRnG0uHshFgpsFGcNF8KMJo7wwh3x+I6rQgm8PXRqVt/w86AqTEsWd
         VJpyflUwgIffRaLNkylPtjQ8c7gccj+6Z2yjpZboNYSSH7SPVCqjcWk95fYafjHLCpkw
         BLaCK6q0nUVUML0FzoPDDBOCcZFqKJJSZexwEFepsttkk+ugV4BHvhiM7wVCHiy2ohUt
         bkpojReHvlQqnv7+5/e5jOakQ1H6Y4efc2opc9s50qwoQRT79uq2yRySMRo1Dr2HDo96
         uRUjyeeAdVX7jP5FBg93x8xsgGiTzQPfA3uY8voBdUB1s1V8IYopQSb9u6/FL8LmtjeP
         yITg==
X-Forwarded-Encrypted: i=1; AL+hErE+8bz2T46ujcHf910LF2GDm3ZXcRc2ymusecAFlLYs9Hj0jM7TO1KsHDb2w8lHzOM4gA9tdRqJIBIMzQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z+GKFF/KOEWErmMvovPtnCJsTzo42efzV4fzJADgR6XYOAuxE0C
	zZj/Xc7UDVcwVGOaTniXYoGflNnB0wmoMWD2B2LOCPBleoWXKAhd8lipFJBCrVeNFU2u/DWyiku
	g/hNrYDJzvQVEcKXJtM4RRLFyJFxsqfHGYCQKRt9yAAmCaa4Ottn03Su/3XEik9weQQ==
X-Gm-Gg: AZFdTZcYMYmhx0B1mHltj7ARfvUcwAvnyvAvSGGmkxuD2p8EynTfEZmORYSjGBJcYZG
	1kyg4JVbNnhAr4AR9laaKHLwBEVURrbiJJzPSkM91koqRmg1MROploAU3wyfBdVevqo/aTvVR0a
	MIEr+u+IlxZAyxdoFTOqKQK50v4MHFpkSSAiuAeQ1nmWpbd1YBtFH5srlJQWSkum3z4WwD+5pHT
	W5v4RhmLZWwlEFO/zRXpIGYw2dN+vGRDis9BoR+NWL7OIOf43+BG2YuA6ErcOHuomAyytmDe3Ka
	LrHoI+TaPMzaaKKXvluabZuJoEAUxg/2ED2TBcGMo/wS9VSKOWNmwnajBC+AdguEWUVkB93dO1Q
	sP48ZjxZ9IVKAUcMrJSZzWMAhwhQRJYQ8KF7OLdcJd/erOM5+4vrkPrlsAzBO+P4rl/0LHd0/ev
	Tt1fGFkC3I
X-Received: by 2002:a05:7300:1486:b0:383:6eb6:5730 with SMTP id 5a478bee46e88-38570e24c0fmr41355380eec.32.1796074265701;
        Mon, 30 Nov 2026 13:31:05 -0800 (PST)
X-Received: by 2002:a05:7300:1486:b0:383:6eb6:5730 with SMTP id 5a478bee46e88-38570e24c0fmr41355338eec.32.1796074264912;
        Mon, 30 Nov 2026 13:31:04 -0800 (PST)
Received: from hu-mohs-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm128672289eec.11.2026.11.30.13.30.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 13:31:04 -0800 (PST)
From: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
Subject: [PATCH v4 0/5] ASoC: qcom: Shikra machine driver and DT binding
 support
Date: Tue, 01 Dec 2026 03:00:33 +0530
Message-Id: <20261201-shikra-machine-v4-0-5c7261806dae@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAPnqDWsC/6XOwQ7CIAwG4FcxnGVhwObmyfcwHhh0grqhsBHNs
 ncXZuLB6MmkafIn7ddOyIMz4NF2NSEHwXhj+xj4eoWkFv0RsFExI0pomeeUYa/N2QncCalND1j
 JugAmq1K0DMWlq4PW3Bdwf3hlPzYnkENS0oQ2frDusVwMeZpbcFLn5BMPNBXBddOWjVBFVatqZ
 73PbqO4SNt1WWwonQnsDX37MrCoQKHIhtOSc/pL4X8r8zw/AUbgaq5UAQAA
X-Change-ID: 20261123-shikra-machine-dc95e3c86af3
To: Srinivas Kandagatla <srini@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Jaroslav Kysela <perex@perex.cz>,
        Takashi Iwai <tiwai@suse.com>
Cc: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>,
        linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        Prasad Kumpatla <prasad.kumpatla@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796074259; l=2882;
 i=mohammad.rafi.shaik@oss.qualcomm.com; s=20260424;
 h=from:subject:message-id; bh=qjjWt8wQPtWUzZC+B8VPeyhFgqXRcwjSMGsFSQa+fPg=;
 b=tby4AtwKzQ3aZoNszFAp+Y6/fLTchlDrbjaI+wy4nv1vhNY8fq2tzcuKvkjaBqR137SPtLTat
 Nn+a8FeKQutAmPlt4pUhtFPSUZr27o5JedGfaTvPRnJDyV9+x3IHrP2
X-Developer-Key: i=mohammad.rafi.shaik@oss.qualcomm.com; a=ed25519;
 pk=KZedmYgMGYOzuTpLGv56tdrL+pTLDP8pdmfQ91xemiA=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA4NiBTYWx0ZWRfX/hI7udJatOsO
 SL9onuMQkW4s/Dmr8ZknfDd0fGUJnaCOn7eArlSjB4UT8SFGvDURiFd5BDdfqaQlSrVC6zaxteS
 Bfr/DrxMcRsKH032yt4YQ1EZOVxPf+w=
X-Authority-Analysis: v=2.4 cv=edqo7LEH c=1 sm=1 tr=0 ts=6b0deb1a cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8
 a=iox4zFpeAAAA:8 a=UqAno8i6ua-NXsc-kb8A:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22 a=FO4_E8m0qiDe52t0p3_H:22 a=WzC6qhA0u3u7Ye7llzcV:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA4NiBTYWx0ZWRfX6SF7y2NyRISL
 qHbs1VL0gqk5ioZLjtyHZwI8LAseudbDGLdv7GI8NG7vNff5At19TdU0wwrr/sUFL+oZMoaDqC8
 EFQM6SCXQc3/IyfxjRWZdzO5JGfFGQFU0bI/CQm/Fczj/46wUqMM83iP357p7Ihz4vPtHFM210k
 vKlg6AFuu7PQU9PcEWNA954oHhU8pg/CA9SXD43+ZoAdrW0k6JlCUDe5Y+xu+vLa/JG6OKVF0nK
 S14jRtWHlE4X8q3r0+jCXpXDyq5XBgJFsYD87oaXFIdYkNbZTxiSwETk8kVlgc0c3E3CqaouazZ
 +kkibOBjhQrUiKHzTlpcgvbOHx+Pii7BhL420BOexF6EX6dq8Ev+Rz8O4r1ekOerPZt14EcErSg
 S1v7aVjJlQ21O1SCE9i1bJEPEHpnUuzj0nLZfmCZN+kOgqo2pyLr417ztR1kNkRH6ysGnPxK1H3
 KZ7mkkMMKZiPj0sbdQg==
X-Proofpoint-GUID: n7L7Xho_2LdUNGS-JesHWDLezNkhfvNi
X-Proofpoint-ORIG-GUID: n7L7Xho_2LdUNGS-JesHWDLezNkhfvNi
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 bulkscore=0 lowpriorityscore=0 malwarescore=0
 phishscore=0 spamscore=0 adultscore=0 suspectscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300086

This series adds Qualcomm Shikra sound-card variant support in DT
bindings and in the sc8280xp machine driver.

Shikra EVK variants use different audio components and processing
architectures:
- CQM/CQS use an I2S-based path with WSA885x amplifiers and
  PM4125 + Rouleur codec components.
- CQS uses modem-DSP based audio processing.
- IQS uses a third-party MAX98091 codec with modem-DSP support.

Signed-off-by: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
---
Changes in v4:
- Fixed the issues reported on Sashiko.
- Dropped the codec_link_be_ops flag.
- Link to v3: https://patch.msgid.link/20261123-shikra-machine-v3-0-e5d074264428@oss.qualcomm.com

Changes in v3:
- Fixed the dummy codec backend ops issue reported by Prasad.
- Fixed the issues reported on Sashiko.
- Reused the existing DAPM widgets.
- Link to v2: https://lore.kernel.org/all/20260910-shikra-machine-v2-v2-0-9bf6bad589d8@oss.qualcomm.com/

Changes in v2:
- Split the single machine-driver patch into four separate patches
  as requested by Srinivas and Dmitry:
  - Patch 2/5: extend hw_params for QAIF MI2S/TDM DAI ranges,
    add cpu_dai_fmt, VA_CODEC_DMA_TX_1 and be_ops filter changes
  - Patch 3/5: CQM variant support
  - Patch 4/5: CQS variant support
  - Patch 5/5: IQS variant support
- Carry forward Reviewed-by from Krzysztof on the DT binding patch
- Use correct struct type (qcom_snd_soc_common) for all priv_data
- Link to v1: https://lore.kernel.org/all/20260611112946.954172-1-ajay.nandam@oss.qualcomm.com/

To: Srinivas Kandagatla <srini@kernel.org>
To: Liam Girdwood <lgirdwood@gmail.com>
To: Mark Brown <broonie@kernel.org>
To: Rob Herring <robh@kernel.org>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>
To: Conor Dooley <conor+dt@kernel.org>
To: Jaroslav Kysela <perex@perex.cz>
To: Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org
Cc: linux-arm-msm@vger.kernel.org
Cc: devicetree@vger.kernel.org
Cc: linux-kernel@vger.kernel.org

---
Ajay Kumar Nandam (5):
      ASoC: dt-bindings: qcom,sm8250: add Shikra sound card compatibles
      ASoC: qcom: sc8280xp: add backend handling for Shikra sound cards
      ASoC: qcom: sc8280xp: Add shikra-cqm-evk compatible support
      ASoC: qcom: sc8280xp: Add shikra-cqs-evk compatible support
      ASoC: qcom: sc8280xp: Add shikra-iqs-evk compatible support

 .../devicetree/bindings/sound/qcom,sm8250.yaml     |  3 +
 sound/soc/qcom/common.c                            |  1 +
 sound/soc/qcom/sc8280xp.c                          | 76 +++++++++++++++++++++-
 sound/soc/qcom/sdw.c                               |  1 +
 4 files changed, 78 insertions(+), 3 deletions(-)
---
base-commit: 8cb402ec2c746f32b17e1aab14e900e7e45cb025
change-id: 20261123-shikra-machine-dc95e3c86af3

Best regards,
--  
Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>

