Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796074466;
	b=JoveeVs7fjs8EOj+gjHkJpPKM4ndiQNu73ITfaknn6O4kGhtkbgB/40BDMWEEfXR+3pf
	 2XPA5WeAXG9VZscBv1Np3XPGkBx3qDJO6y/JJVhEDxkGFbEb/N4k0ealt5S1/wqCp5yhZ
	 6RAWZgaG3kkI7JH79FLIYbV8RBS2d1GYM4HuHA3SE7VY07PxLUYrjjPWuvTRNqwVKvbew
	 TY2d3i/V2mrPv5Eu9Ms5vYU+gwMw+njd29GgH1je5XqmIB2ni7f4pxxGEdeERFfRYdMfP
	 ox+qZVc2AfsKwKyHi4zjP3qwJoqU6vamvLhpLg+xz0EnCZBKylP0Xs6QCus5u2W+R7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796074466;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=jum4/uRb45CHstB9HtemJY0S0LhZCvxc8qnn2UFsheA=;
	b=lKplMeQ1Bs6qf2+Zub5Iy4KUh2MVO5GeFOOU+yNoYjwMeuaeOTeeAHDQ4Echn2mI3G92
	 DFotfgG6j+PC1M7+GnqvzNHCeoggI9DCAtknTgApf9jiAezNgsYToRowQVFk/8gC+/jPG
	 6Kfo0+Ma+LBaPmCMlkZnd6mBp+Pe6p9DZIKG1/9IAZV0vkfmAj/ypsXO9CMEsi8BXu4Ee
	 gGBLXlHxQX9YNoyNX0O4CGkTk5b9kF/kgIh3DibocTNYqkZVQS1qcEbiZ5vc+5fIYKR6Y
	 VFg+0HdEkUMkPhJ/azDDCT5Enhp9sq6HSflmMbtNDV3Tc1RrCzel0RUkwbIB+ZyNrDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BtEm4l8T;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="DEHP/r11";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9927D606A325
	for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 21:34:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9927D606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BtEm4l8T;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DEHP/r11
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUKQQ3Y3838806
	for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 21:34:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=jum4/uRb45CHstB9HtemJY
	0S0LhZCvxc8qnn2UFsheA=; b=BtEm4l8T6bLdgbL3Vs2O/a28rBiZFLpmHSoCBM
	Ncpb3BPTpDatbx0V11yv6jV2aKFH1sOCdqzKIC5amk5mujR+eL9a52TH8uRXXH5U
	hrQVozkxkKWuL+0EHQEOqkxRZNFA+P8eEc35MCLsYCjWNwzQBlhccccW581+TzIW
	kSNPLGqKqoIPGSg18KJU+pG5vx6L9k8CNDznYu9rXwW4mArBrHH3Uo+aOidEPTXG
	hqRtiznvi/5wX0tVgq8KB9F8WJEKdHfeH0NRQnx+EjTOJE7/p+IofYteipa3RLLJ
	ZhKUsWIA1HXZLq6/HjcvPS87LDEFI13gBhZf3pjTCAtq1UWA==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j96c0twtm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 21:34:24 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-33c35f5ca6cso12906724eec.1
        for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 13:34:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796074463; x=1796679263; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=jum4/uRb45CHstB9HtemJY0S0LhZCvxc8qnn2UFsheA=;
        b=DEHP/r11yIyxHrPgchPpl+OJTAUbP5lqt5ZHgvmUATyPzF+l4l1FKawf8lXb8w9QA0
         MBaNeiDquI4iAK4E0DBO2HrlMONOI+pdQn+4c/EGTmJGTdV58FdiyFHqyLoeN06wkU3H
         ouengvSxvvClgNmme7LXGaLGK1z0b8qPKd3F3VUJt0m+kPYovi3EuwD6/gk/uoRSLXhG
         UtVoM8tS/rbvMJE5ItwTJ2wW1tY3kpOaPysEqCbF+X6Q3lFjpZKjKQzxIFnYQak0arik
         PkI3Z01t7DCLsFH2k2Xf4LIb1bywqZa0H6RGqwesfsKzkS6sq9h5PVzp4aMtXOyKNKWA
         NFpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796074463; x=1796679263;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=jum4/uRb45CHstB9HtemJY0S0LhZCvxc8qnn2UFsheA=;
        b=DUXMEhOCM8M5Sa4c29DyQlqL+NZJMeKFGBle8jwaA0SNB4MnLQKgE80v1jmJQq45jM
         uTjFJR/l7xdVgpL0p82GrdxGgRVV1qnRDtGdhvejf7O5lQgVjmz/IYqrUZcNI/jN7KSX
         K5orbFuNQBN5OFmTsMbJp1MIH18mnTedhnDfg1aLpqJaR5gvL1wNfyMlM+mrku5u0sCf
         87vToAwFs9seD9gOepxCQ7LjY4zCK25VJd0Q2IVfo2Xrao+LbcShhONIj94XWJ0XL74F
         BQJPQZaAnQO0aBsf91/LSo+0R7JqD2E+XZSIpBTfJ28TPhlYVp46Ektei97GViPDa6YV
         39pA==
X-Forwarded-Encrypted: i=1; AL+hErESRv0FmmTY5KJ2zczgoMrm3pNu3MZAAE84Oe+gZNegvCjY5BLc4BHNpOXk2+RxF5JL3WQKBSP3BLcOtw==@vger.kernel.org
X-Gm-Message-State: APuU4Z9eK9C42QyouNW5exMN1Mk/URgLDN65+fZdblm2/cwa2RDd+JjH
	z01NezqLIXJybBcgHV9eOhU4R6nGpfliNynO6xWLID0TStwmrUu9Zoh6HQtAxp2hH7miXrO22jY
	pgsDLrQB79QYzDUbkHF9JQItiAbB/Rlh0CmlvrGPOvDv/L25SjQ4OJdD2pflpdgZuYQ==
X-Gm-Gg: AZFdTZcH2VzHKEanD+w3VH7g7fVh1IYazvaFXAjmR+zufCFRpwqzwWbH1G1Vcjn5Agj
	RhRTGISIZLJd28kIdoh2XmhNH78DaNHVn7DXM4WtrNDq9j78yKR8/2cBtBdADqucV+3nFOXKJz2
	QMUILchoijdsv8EuklVSabXOoNwwNPneIvldb60SewktLz8k0UTCW7Ff7ggeWd1Q7l9vW4JY08F
	Gn5LKo2vr3DR4F+e5VkdZ/ZischT/Ypj0QpKDNdgOSzTIl2zeKV7eB7Jb+ir0PuqeLHXcRJAa/b
	9pqfW7z1ylGDvuAM3w50+WZzJRtrHoQpz8Zgl0/D2QAguavydIt8t8hNCYodPdDLhaQE43d3ct7
	Lz7cGLfpoX93OPuWc99GFmVDhcguZFRO9mq+/FStGpNWGRWaZPS5yDj914KZf9k5P4tUreZbp3M
	EgNyqCCjgq4w==
X-Received: by 2002:a05:693c:60d4:b0:37e:fac6:7ef1 with SMTP id 5a478bee46e88-38571120627mr34996074eec.39.1796074462910;
        Mon, 30 Nov 2026 13:34:22 -0800 (PST)
X-Received: by 2002:a05:693c:60d4:b0:37e:fac6:7ef1 with SMTP id 5a478bee46e88-38571120627mr34996047eec.39.1796074462201;
        Mon, 30 Nov 2026 13:34:22 -0800 (PST)
Received: from hu-mohs-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386f676c3ccsm26852218eec.12.2026.11.30.13.34.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 13:34:21 -0800 (PST)
From: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
Subject: [PATCH v8 0/9] ASoC: qcom: Add shikra and Hawi LPASS macro support
Date: Tue, 01 Dec 2026 03:03:55 +0530
Message-Id: <20261201-add_shikra_support-v8-0-5e56d0ad3810@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAMPrDWsC/62Q3UrEMBCFX2XJ9WbJn0nrle8hUqb5sVF3UzNtU
 Ja+u+kuohfbGxGGgQNnvnOYM0Gfo0dyvzuT7EvEmE5VNPsdsQOcnj2NrmoimNCcM03BuQ6H+Jq
 hw3kcU56oUz2AbINSSpB6OGYf4scF+vh01Tj3L95OK2l1DBGnlD8vqYWvvmsA4+pGQFfuaB1GQ
 98GprXxmsuHhHh4n+HNpuPxUBdZo4r+gW20LbqShHUgmRDSWLtBMv9B2n9/TsibBFMJpg8SgDV
 tsHqjS/Ory99Jy7J8ASKmaT/wAQAA
X-Change-ID: 20261106-add_shikra_support-d4baa39f4442
To: Srinivas Kandagatla <srini@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Jaroslav Kysela <perex@perex.cz>,
        Takashi Iwai <tiwai@suse.com>, Krzysztof Kozlowski <krzk@kernel.org>
Cc: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>,
        linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>,
        Prasad Kumpatla <prasad.kumpatla@oss.qualcomm.com>,
        Sarath Ganapathiraju <sarath.ganapathiraju@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796074455; l=7420;
 i=mohammad.rafi.shaik@oss.qualcomm.com; s=20260424;
 h=from:subject:message-id; bh=bCvy7e0Q6WOfOiywKu1LnROlNsdfGfw1EDaj/QOQgxY=;
 b=/ZBq9W5NsiDzSFPxfJmaQUJvcc/OH642lPWYF/7I6yRyNuHjH3STmWcmS6yGA5vBlls0b9kgg
 IzK+R/d72HfDNoukW/P29Rovc6h87EKGXbOFsaTKj8/W5Gic74CZZuw
X-Developer-Key: i=mohammad.rafi.shaik@oss.qualcomm.com; a=ed25519;
 pk=KZedmYgMGYOzuTpLGv56tdrL+pTLDP8pdmfQ91xemiA=
X-Proofpoint-GUID: fdnaL6DHI0UVMLsbIubJMoDOpFfCLR_c
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA4NiBTYWx0ZWRfXzf598KHqOWsM
 57Hja4cEu4GwHf3zgCgAEoA3OpQiS1izGLELYZ3nyXyP7ABt1jYkZgCRQbIbbZzz5FXOpIWhtLt
 pImsT7cxYi/M3Z2SJX6OahssWYpmeCU=
X-Authority-Analysis: v=2.4 cv=OvnaWC/t c=1 sm=1 tr=0 ts=6b0debe0 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8
 a=iox4zFpeAAAA:8 a=vVXzO8Y9Qna1OQ1r6xcA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22 a=FO4_E8m0qiDe52t0p3_H:22 a=WzC6qhA0u3u7Ye7llzcV:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA4NiBTYWx0ZWRfX6pioWgrFZoZb
 bUV/9uGC4xthS52LJ/dms094PjYW6R8zJJK/UhehGVqBvFiPZY20+Erz14YRTGCpFbA5MoMX5vI
 1i+TSHyVkW3RDQoVMeBVVH0xE6GzuNDONOB7V2+Npvxr/hJmfmNT+2vFgv6/WLG8KZ8MPMosteK
 5VOj/s+A6dG8iR1hZp66xDt/SHaRSCAfbGBlKC5qw2F2LXf7hCFm6vArvyKpR1aKEKBRIu4hy6t
 NbRg3dDRTICfrKbjDlsGnl0Yefv514v5QFnsNU2ppvArYrnBHM3e9CFsvUT5Q+2Gw7WGNiJWx8p
 c8F+D9yKz28DhcnOMmKo3TdOHEPX2VPzQKBlCt60Yx2kmySBCfiAlmDcW7NE5qab9tmk3Bgsxz8
 GSZEvsQCs3B35cclTe8nmnIa9B1A7SWhV6rRSXjvHiSp9uvVMCXh7q4/6G5gztWjkFtK/j+W4X7
 un2Px6alLXxY3BCqW9g==
X-Proofpoint-ORIG-GUID: fdnaL6DHI0UVMLsbIubJMoDOpFfCLR_c
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 malwarescore=0 clxscore=1015 suspectscore=0
 lowpriorityscore=0 adultscore=0 impostorscore=0 spamscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300086

This series adds audio support for two Qualcomm SoC platforms — Shikra
and Hawi — by extending the LPASS codec macro drivers for version 4.0,
and by adding SoundWire microphone capture support to the VA macro.

Shikra (LPASS codec v4.0)
--------------------------
The first part of the series targets the Shikra platform, which
integrates LPASS codec version 4.0. This is not backwards-compatible
with previously described compatibles, so new DT bindings and
standalone compatibles are introduced for the RX and VA macros.

Driver changes include version detection enhancements (including a fix
for the missing v2.9 version string in the common helper), FS counter
bypass programming required before the codec is enabled, and a v4.0
specific regmap configuration covering the additional adaptive filter
(ADPT) blocks at 0x0800..0x09a4.

SoundWire microphone support (VA macro)
----------------------------------------
The VA decimators previously only supported DMIC inputs. A new patch
extends them to accept SoundWire microphone (SMIC) sources as well,
updating the ADC_DMIC_SEL mux programming to be resolved at decimator
enable time rather than at mixer write time, ensuring correct operation
regardless of the order in which userspace restores controls. DMIC-
specific HPF programming is skipped when an SMIC source is active.

Hawi (LPASS codec v4.0)
------------------------
The final three patches, add support for the Hawi (and Maili) platform
which is based on the Bolero LPASS codec v4.0.

While v4.0 shares the same RX and VA macro register layout as the
existing v2.5+ path and reuses those helpers, the TX macro is based on
Bolero v4.0 — an extension of the v9.x TX macro that adds a port-select
stage in the SWR microphone input path and an adaptive filter (ADPT)
block. The ADPT block must be disabled before a decimator is enabled;
this is gated on a new has_adpt flag in match data since the register
does not exist on earlier versions.

New DT bindings document the RX, TX and VA macro compatibles for Hawi,
noting the clock differences: the RX macro uses the 'lpr' clock rather
than 'macro', and the VA macro takes an additional 'heartbeatpulse'
clock sourced from the LPASS VA CSR rate generator.

Signed-off-by: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
---
Changes in v8:
- Enable the VA macro heartbeat pulse and the RX/VA macro LPR clocks on Hawi.
- Fixed the issues reported on Sashiko.
- Link to v7: https://patch.msgid.link/20261123-add_shikra_support-v7-0-7bf3aa089fc6@oss.qualcomm.com

Changes in v7:
- Fixed the register mask to use the correct value, as reported by Mark.
- Dropped v4.1, as Hawi and Shikra both use v4.0 with the required
  board-specific configurations.
- Handle FS control and ADPT control through board-specific data while
  sharing the same v4.0 version.
- Link to v6: https://patch.msgid.link/20261106-add_shikra_support-v6-0-2cda302237cc@oss.qualcomm.com

Changes in v6:
- Clarify the LPR vote naming and document why Hawi uses a standalone
  compatible instead of the SM8550 fallback.
- Reorder the Maili/Hawi fallback before the SM8550 fallback.
- Link to v5: https://lore.kernel.org/all/20261014-add_shikra_support_v5-v5-0-fb9f0667e613@oss.qualcomm.com/

Changes in v5:
- dt-bindings: rx-macro: drop the redundant clocks "minItems" from the
  shikra conditional, it is already set at the top level suggested by
  Krzysztof.
- va-macro: shikra: do not hardcode the codec version in match data, read it
  back from the hardware and cross check it against the registerlayout
  selected by the compatible, reported by Ajay, Sashiko.
- va-macro: SoundWire mic: do not let a write to the DMIC/SMIC mux that is not
  part of the active path reprogram the shared ADC_DMIC_SEL bit of a running
  capture, reported by Sashiko.
- va-macro: SoundWire mic: clarify that only the HPF zero gate assertion is
  specific to the DMIC path, in both the commit message and the code as
  suggested by Ajay.
- Add device tree bindings for Maili.
- Prevent duplicate registration of TX DECn MUX controls as suggested by
  Mark.
- Add v4.0-specific regmap_config and default register table.
- Link to v4: https://lore.kernel.org/all/20260922-add_shikra_support-v1-0-6c6cb6444caf@oss.qualcomm.com/ 

Changes in v4:
- Added three new patches for Hawi / LPASS codec v4.0 support (DT bindings,
  TX macro Bolero v4.0, RX/VA macro v4.0)
- Fixed all issues reported by Sashiko in v3.
- Link to v3: https://lore.kernel.org/all/20260917-add_shikra_support-v3-0-fc0e79c341aa@oss.qualcomm.com/

Changes in v3:
- Added Shikra-specific clock constraints for RX and VA Macro DT bindings.
- Restricted clock and clock-names properties to align with Shikra hardware requirements.
- Removed dead code from patch 3 of v2, as suggested by Krzysztof.
- Replaced open-coded checks with a flag-based conditional for LPASS
  codec v4.1 specific configurations.
- Reused existing SoundWire microphone widgets, as suggested by Srinivas.
- Switched the regmap cache type to REGCACHE_MAPLE.
- Link to v2: https://patch.msgid.link/20260910-add_shikra_support-v2-0-fdd2129c696c@oss.qualcomm.com

Changes in v2:
- Updated FS CONTROL and ADPT only for version 4.1, as suggested by Krzysztof.
- Addressed Konrad's review comments from v1 by replacing magic numbers and
  lower hex reg values where appropriate.
- Link to v1: https://patch.msgid.link/20260608172023.2965292-1-mohammad.rafi.shaik@oss.qualcomm.com

To: Srinivas Kandagatla <srini@kernel.org>
To: Liam Girdwood <lgirdwood@gmail.com>
To: Mark Brown <broonie@kernel.org>
To: Rob Herring <robh@kernel.org>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>
To: Conor Dooley <conor+dt@kernel.org>
To: Jaroslav Kysela <perex@perex.cz>
To: Takashi Iwai <tiwai@suse.com>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: linux-sound@vger.kernel.org
Cc: linux-arm-msm@vger.kernel.org
Cc: devicetree@vger.kernel.org
Cc: linux-kernel@vger.kernel.org
Cc: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>

---
Mohammad Rafi Shaik (5):
      ASoC: dt-bindings: qcom: Add Shikra RX and VA macro codecs
      ASoC: qcom: lpass-macro-common: Add missing v2.9 version string
      ASoC: qcom: lpass-rx-macro: Add shikra compatible
      ASoC: qcom: lpass-va-macro: Add shikra compatible
      ASoC: qcom: lpass-va-macro: Add SoundWire microphone support

Prasad Kumpatla (4):
      ASoC: dt-bindings: qcom: Add Hawi LPASS macro codecs
      ASoC: dt-bindings: qcom: Add Maili LPASS macro codecs
      ASoC: qcom: lpass-tx-macro: Add support for Hawi
      ASoC: qcom: lpass: Add support for Hawi

 .../bindings/sound/qcom,lpass-rx-macro.yaml        |  39 ++
 .../bindings/sound/qcom,lpass-tx-macro.yaml        |  23 +
 .../bindings/sound/qcom,lpass-va-macro.yaml        |  40 ++
 sound/soc/codecs/lpass-macro-common.h              |   8 +
 sound/soc/codecs/lpass-rx-macro.c                  |  29 +
 sound/soc/codecs/lpass-tx-macro.c                  | 586 ++++++++++++++++++++-
 sound/soc/codecs/lpass-va-macro.c                  | 473 ++++++++++++++++-
 7 files changed, 1165 insertions(+), 33 deletions(-)
---
base-commit: 8cb402ec2c746f32b17e1aab14e900e7e45cb025
change-id: 20261106-add_shikra_support-d4baa39f4442

Best regards,
--  
Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>

