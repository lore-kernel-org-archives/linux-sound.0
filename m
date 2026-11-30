Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796078432;
	b=u4B+3jTStzSZxJB0R82Bp3MrD08lCW/kd4yWPGLDcg2NTDJ8MNpHzD18E2E8zF1vBa8C
	 2xBcNSw/K3TsEmPgsA67JXpnOjH80kfpTd17ri+JyXXudfv61OqUSoKt14YUyrnFoVaQe
	 ChKpJKZAgjABnxASF4/C2pXJAoCQoKLx5DWojZFlF1pus1EQ6JeispHGJ/+Vr0H86tENM
	 SyXfSWkjqE1sWO2D8Iuf0wjGkm6h4ls1HbyaYDeJ+r4wNmZvO/WBohsgaB/R7mu6lO7Oo
	 zwtduFpScwPRmvSxK54fc/Yccr6/ZXc73CAvAThcG6IfGVzPLfAj0PpufWB/PPYFGqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796078432;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=IV5KP2kFg37VY9giXGuFf/rCi7TXj7HTUConjf2lTII=;
	b=UbgSb8tnBB3PFumQJzNBMhjnrm2XClspJyq7d1w8PyPSSwP3ScOF9WdwkwjIjrzYaT3Y
	 Xf6LWLsT4tJYmNXZoMTTWlNOlyQK72xaJmwXAIXirF9TgegbTqHovGZyk//D2NaxTXD15
	 XrTFuiTXih6hfVbIl16RxQ0ALvdUG12rtv3ql+/xfPw9mOC9JxGOdu9M7XLw3oWCIYwv+
	 0k8IMK3yovHjsNaqUbj79ZTnKVYE3814fO/7nBnkeQmOL8VOs2SyAM6ZEPcpVyZdPZF5d
	 8vBLaILraafaJmnYNkehrFJjfsZXpz2cs+zjn1qKVr72k77amyXrr72bzJueqENspjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BQsv+j3S;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Pn26lRlY;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70CE4606A325
	for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 22:40:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70CE4606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BQsv+j3S;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Pn26lRlY
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUKwQbR3812014
	for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 22:40:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=IV5KP2kFg37VY9giXGuFf/rCi7TXj7HTUCo
	njf2lTII=; b=BQsv+j3ScmKvX6cTpjfREU+l3o98SDgirY+n8N+lfM9LxJ4eM5v
	OWEGWtyAX89WCCS/VeczXAsYnZS4Uq9Nk0C7ljGKJM1sHbYefQVB1eV9ZCsXMLJT
	9BM8ZZpkcezUrXstyR4tsI2rUGdPy0opDanpeFXUbFN6y4ShAr9FKGMBwb+z41LC
	YyKS8IWyodsLZjzkbEOJnsFghtUzeQ6qt5JZxNpz5zgqF2PdRJRFGyhH8Pp9vzKv
	YUu3DNSEOADIv9RENFOBxqJwfz62elGJrtEayJn9q1Ga3aV2sVWJCr3DSFbTNDrO
	uuWaB5CaXICsU72vA3XaUVYped1BFy5WlAg==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9gnbgak3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 22:40:30 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-93f2373e9b4so1276983585a.1
        for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 14:40:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796078429; x=1796683229; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=IV5KP2kFg37VY9giXGuFf/rCi7TXj7HTUConjf2lTII=;
        b=Pn26lRlYiKnUy7xQnsTx14XzxnN6pZkLhr09oiDlYvID/U+/AYjPWtYw4ch6SmpqKj
         Vv7U3bCIYiQmsLQp53yd6RG6I9H/ppaMW9ytAiyVvpLADErTAD/cob8wr3C905ryx5L9
         ZI7aiJ8BroYFZjeMZnkhZtR4wF2w79ZNCO3u4EFDv8mxIXWfhdLIYvW3vAynLalqE79R
         8u9xuhDCEYGGC5YST5T24OQCgLTZUtm1WFbBqrUd8uLJunFYT+17wClbI92/ALBrjyxO
         /m2xSsB5Pl82zNFHulqtFayy1PkW2W8gfEhP+KaIfIjkgRFbX17xWZ/NeX/FlpQjgV5E
         a4Hw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796078429; x=1796683229;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IV5KP2kFg37VY9giXGuFf/rCi7TXj7HTUConjf2lTII=;
        b=24J1gBVth4KjvfNEbH0pTFiP4LrBxG2gWby1MjGgfiNuYx6Q5HZTGB+9bMeXZZRRAV
         EyXy2M0f9xoQpAdhASmx0S1fF0vthjsdMx4zz6zHOS4x/mw8wLCMvNb4IpTKMj0qm47F
         ols5bby3f/VgdOp6b6WVukaP2We1xFG5zYiG9Gw82dQzCy/fnJgNbtKy+orC/cDhwq9X
         6NT+iFXmjjbOQzniWSHAY1yoys6yOKcUzlYUQBET8iGvAo8xSs2ivGQ5ppr8k2P7Xbwe
         zvY/q7UWqj3aI1XMduUakPNTsgEUORrOfCPJ77XpYyVjRoqX+UuVmQrTcUwBRKRVjOsJ
         n/+g==
X-Forwarded-Encrypted: i=1; AL+hErF87z4uXJU4Ionuc7xRA7DzmbhsJ6FlyiQflAbrNG1W7uX7eDr879uu39vqTddI141gFuyMoozM3Rb6gA==@vger.kernel.org
X-Gm-Message-State: APuU4Z8t1bI7+CocBMpppWhsRXc/ukHAeeR6TgtjnniIAFrdlZxGEtCZ
	Ru3TT4j2JWp8oSspAYUvNI5GALVrFh2xZY8Lf/DJuPadoxAgX6hCGUzjEHze/jKyyKXuM8iK8da
	kw/LXXOr6K0E4OsA1BnUWr270HYxExUEbLtmPsbBH/oaK9RnXm0Hoo3cHQ+5JDixLfibBx+smRg
	==
X-Gm-Gg: AZFdTZd0UkcAyEb8ZFl33Wdv4kymGHouWkzWPm9dZrfcSbVbupKBLSt1JycerIxIzee
	ff51R30fYw9FPMFWMJ7g725ftPhNpV3aDLTXwpFqlyiqiObeZ3SkB4t10LnTiu36vs1SdLG8w/V
	dHfMRynYPSeK3PVMswDpJ4GWMRxr78WRMhY1G/64A4sLeZVrp9zlkGe1ASdeh4OUX4Wk/1K1p6S
	4UzOtrpJaeFuKN5IHWGfldhxzRb8n8FAP5nvQi7meWINI+EGDGTgrbEPwkzefqh7ASQZauMCr21
	i88uSyBK5gNCXCEVTPhR0X8KKeFoJRUguPmOWNViR2Hefi6h/f8JOpvDckdoGkA6Sq7f1puTzol
	RoS1Gx5ifLrrwvSU67opWtScr0KDaifBU5YLGLj0wgAOPG6tns3L/JFT5lbZoqJJy
X-Received: by 2002:a05:620a:2610:b0:947:920d:3408 with SMTP id af79cd13be357-949bab188famr6789293685a.46.1796078429398;
        Mon, 30 Nov 2026 14:40:29 -0800 (PST)
X-Received: by 2002:a05:620a:2610:b0:947:920d:3408 with SMTP id af79cd13be357-949bab188famr6789289185a.46.1796078428793;
        Mon, 30 Nov 2026 14:40:28 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab65cb42absm66697503f8f.1.2026.11.30.14.40.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 14:40:28 -0800 (PST)
From: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Bard Liao <yung-chuan.liao@linux.intel.com>
Cc: Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
        Sanyog Kale <sanyog.r.kale@intel.com>, Mark Brown <broonie@kernel.org>,
        Jonathan Corbet <corbet@lwn.net>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
        alsa-devel@alsa-project.org, linux-sound@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-doc@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: [RFC PATCH 0/2] soundwire: multi-direction stream API
Date: Mon, 30 Nov 2026 22:40:16 +0000
Message-ID: <20261130224018.20359-1-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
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
X-Authority-Analysis: v=2.4 cv=Y9BtIReN c=1 sm=1 tr=0 ts=6b0dfb5e cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=tSXitxaNE1rt3D8SdI0A:9
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA5MSBTYWx0ZWRfX/E5VAUbvTEBX
 8oYn8EROigxaetDmaYdEKITsR/7C6RbXq8PnzvwB8nYdyE3QoGjkTLpczdXkx4qtQXqCvr7pdtW
 +/dakdBKCPnjm6r7QV3B+5xjO8fgJxo=
X-Proofpoint-GUID: dZHGRRouxqsZPoEHcBrqgmfeAN9C_mvc
X-Proofpoint-ORIG-GUID: dZHGRRouxqsZPoEHcBrqgmfeAN9C_mvc
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA5MSBTYWx0ZWRfX6Hx0EAAO+jcU
 obfJSUdSMXN2uhQ1cVHSbgezFsIosDYnqLjnAW9f77Cgg+XtfG01ErxaAyxlACMm6swKhLXQSf1
 AbhNhz7MFuzLITRZ3nbt1wHzmd0c5A+CUCkhaEgc7KxpsaDQUqJgUaRJp+2lQNDpdJodSoGjgIM
 pr3NAC1t0owjR5PaYg3VDMemGtfzb91U6w2BLhd9/JAIkZMgNa/dZSi1cjsLNPE5PokdSmTJ9oE
 MtWMPkxkpq9zZtXOviE788D44MlLgon8xGJVLy6opD1DsxX5pHs+xpVMJ3hBN+XoFRSIdK38cvc
 MzxAymrKBQUhcK0kMrkqOEsUZVxMi902znQMyThP7graTDGe3O2r+ACWvAz0v0y9S6Kc3Xllgmm
 aBTFqa62A07UNOuHeY+gkhu8B0pJzhqB9bMzLgS524lvJEayVkwGq18tlcGFs245UqwdS1BBOFb
 LxU/m+4H8V2UuZTU0iQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 phishscore=0 adultscore=0 malwarescore=0
 clxscore=1015 lowpriorityscore=0 priorityscore=1501 impostorscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300091

During Speaker Protection patches for Qualcomm SoCs, Pierre suggested
that we should add support to multi-direction in sdw_stream.

This patchset is to start that discussion on how these apis should look
like.

Some SoundWire codec-codec links drive more than one direction on the
same BE and the two directions are coupled on the bus: they share a
bring-up sequence and want to fail or succeed together. The first
in-tree case is WSA playback plus V/I-sense feedback on the same BE
(DSP speaker protection and thermal/excursion feedback).

Today callers like sound/soc/qcom/sdw.c hand-roll that: call
sdw_prepare_stream() / sdw_enable_stream() per direction, open-code
rollback when the second direction fails. The branching lives in
every driver that wants a multi-direction codec-codec link.

-- DO NOT APPLY THIS PATCH ---

This RFC proposes a small first-class object for the concept, so the
coupling is expressed in the type rather than left to caller
discipline:

  struct sdw_multi_direction_stream;

  void sdw_multi_direction_stream_init   (struct sdw_multi_direction_stream *md,
                                          const char *name);
  struct sdw_multi_direction_stream *
       sdw_multi_direction_stream_alloc  (const char *name);
  void sdw_multi_direction_stream_release(struct sdw_multi_direction_stream *md);
  int  sdw_multi_direction_stream_add    (struct sdw_multi_direction_stream *md,
                                          struct sdw_stream_runtime *stream);

  int sdw_prepare_multi_direction_stream  (struct sdw_multi_direction_stream *md);
  int sdw_enable_multi_direction_stream   (struct sdw_multi_direction_stream *md);
  int sdw_disable_multi_direction_stream  (struct sdw_multi_direction_stream *md);
  int sdw_deprepare_multi_direction_stream(struct sdw_multi_direction_stream *md);

A group with one constituent behaves exactly like calling the matching
sdw_prepare_stream() / ... directly, so callers can use this
unconditionally instead of branching on dai_link->multi_direction_codecs.

prepare/enable do all-or-nothing rollback: on failure at step N the
earlier streams are torn down in reverse order. disable/deprepare are
best-effort (first error returned, all entries walked) so the bus
always ends up quiesced.

sdw_multi_direction_stream_init() exists for callers that want to
embed the handle in their own state (dai_link drvdata) and avoid any
allocation on the PCM hot path; _alloc() is kept for callers that
prefer a heap handle. Both expose the same lifecycle entry points.

Patch 2 illustrates the shape at the call site by converting
sound/soc/qcom/sdw.c. qcom_snd_sdw_prepare() and _hw_free() lose their
hand-rolled rollback and funnel single-direction and multi-direction
links through the same code. Patch 2 depends on the WSA
speaker-protection series for the multi_direction_codecs dai_link
flag; it is included here to validate the API shape and is not
intended to land through the SoundWire tree.

Open questions
--------------

1. Future: coalescing the bank switch.
2. SDW_MULTI_DIRECTION_STREAM_MAX is set to 4 - comfortably covers
   WSA+VI (2) and leaves headroom for future TX+RX+companion-amp
   topologies. Let me know if a different ceiling or a growable
   backing array is preferred.
3. Bank switching.

Build-tested and exercised on Qualcomm X1E (Glymur CRD) and Lenovo
ThinkPad T14s Gen 7 with the WSA speaker-protection series, which
is the first in-tree user of a multi-direction codec-codec link.


Srinivas Kandagatla (2):
  soundwire: stream: add multi-direction stream lifecycle API
  ASoC: qcom: sdw: use multi-direction stream lifecycle for
    prepare/hw_free

 Documentation/driver-api/soundwire/stream.rst |  50 +++++
 drivers/soundwire/stream.c                    | 202 ++++++++++++++++++
 include/linux/soundwire/sdw.h                 |  39 ++++
 sound/soc/qcom/sdw.c                          | 113 +++++-----
 4 files changed, 353 insertions(+), 51 deletions(-)


base-commit: 253f86660c1f882fbf554db5eaa34bc5d66dc7e8
-- 
2.53.0

