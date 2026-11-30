Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796022840;
	b=l0Ozs3wMzqgRyL8EKU0xSqug2L3shfhPt1Rs5kb5jn1HWfRdSW5IKJlHtsSumy3jq9Kp
	 AoFMwmccK7y1qnyiTr+kxIAWdwk1j5Qv2O4rhUEjf2S3EiNbnkFjgV2JVMrKOi4n+gULy
	 qyFMGP9IUMywQd1kmn2T5zNoJdOgzBaAEnkFF0//KGECHsGJvGv9wUNDye/zxUksiycAB
	 jC64j+lts9nBHDM8rQqjtr/uA9eCbLDb+OzGNJP9NEZh0CLqMMMwYYGUfAudl5ClJJVAp
	 R53+JNvD6EIbQDXmM6fbujGjuUMHlrmTSRwT2IOU+b8myUZQ5VTPUk8bvRvVI+hE8xA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796022840;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ub3F3GPSkz/1mwPMKquMEE2rUk4RA1Hv/4507A9U0js=;
	b=qDZzJeseYSwGP0XzKMoy3ZJ2ac57ObtSeazoZpYcC8XbZPUKNyTJ1aDl+bgtWOR04hBb
	 BJJYT8ywdciB4xUwmNkSx3zfVfdiolz3TAix/jH5KMWGReFtrx4/jvncYTywVIXIipS28
	 w9OzQp9K9hevQF2m1qLKlr+pVHXWD6+pvt47m0ZbwakXKxbcsGgdSIyvr4lSjQGfVgMx1
	 GdGA6k3m2gxKRQFflkoclFzruk7g17aTVA7w3ZYf4qbOGo4y4g4ATaAdAFPtH6leR4MhO
	 hU0uexFdPRY64mJE7uo4jj0rIrDdeceNe12Eb/8zQosYprez2yGWzAAl5QFhxQITeog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Cy4joX51;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QbUBLlgI;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCAD4606A325
	for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 07:13:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DCAD4606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Cy4joX51;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QbUBLlgI
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU5GNq11808482
	for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 07:13:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=ub3F3GPSkz/1mwPMKquMEE
	2rUk4RA1Hv/4507A9U0js=; b=Cy4joX51dQhPmiHQCvAWysNvksNZ+b+Tdvv2fy
	wRzpyl8pJsMmZeNp8K+I2zy6P6UESXXxi9O9hMZZkcqhtqcR0ppRzyk/4V8K1Hrs
	+3mdP5LvTAi+WmMlRkwK6Vjx/5/P7C1Wz9PT8WvMtW2AIplaw16jMlR6oQw6YzIm
	fkjL2AtdBhU23a2CYfiqDBwzOl0pyGjD2qwTTWpKMy0P6IcadzTnQQ0BfcEGDnAz
	Mma/irbmcTZvxSnzLcutfGLGeJjjoxAK7I0msRRHp5BncGKbNVkENIgYHfQ83Btc
	9iDe6uPtJtGJ56AgqY/62I/bKHuf4d2+iTnrwL5B//HMVjZQ==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7q1u54sk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 07:13:58 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8a079256596so7182686b3a.0
        for <linux-sound@vger.kernel.org>; Sun, 29 Nov 2026 23:13:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796022837; x=1796627637; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ub3F3GPSkz/1mwPMKquMEE2rUk4RA1Hv/4507A9U0js=;
        b=QbUBLlgIlUODgRmWX30OLBAoH6eUaI+Ikjl3q+tprAGQ6galIWQ7jcap2vfYX6m3Hi
         FgUcB1bksiUAOa1I9Oezch8LB32U7GkaS/rajXCJJI7nlki36O2Re/tw2+flhmu/qnE1
         db5Qe59eYgSWjiPmUcXA+YWApyfLA51Yjs9rKVY+p8KgmWZgOiAhpMass+ld03eReC8w
         QmDTMLQ6pDN5tsPhkHACBrOevEF2qU4TExuffsTLgdmvPox8SsQGwZgYWJxn1d1Zhi+g
         8Od+4bWY+lC978uZDoSkGlNNWsZLPLC2GovLU7+79c7z6MorMyZqvyXZDrTsZ2jsA0+b
         nqRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796022837; x=1796627637;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ub3F3GPSkz/1mwPMKquMEE2rUk4RA1Hv/4507A9U0js=;
        b=v3i3CgMMTFF97ByndQq/7u3efgXlk55ncfQVE9OQVSQXsTRnvice2PoBknPZTSEOSo
         e882I+zXIARFCJWYnignxtfWlpBGc2+pRv5ZkKc1OOmZ+XTBNoOk+YsFFys18CznrZKx
         K+fDlKT4Jq2FIx1/0mzMuybRd/HyCNOBDGkGJkhEikjZzhDcQbJph3d0kZAM8iAAiS2e
         nfIipJATglXko7kjcb+aCGJ1lIJ8VjcF0DEvAgZznQVPC8L5UG/voBs5KTfL/Xx68/u/
         AU41YQMl5eTmtfp5sevZHE2ka05U20VSy2JBH2x4gcj4UEiAINKWTSciR8ARe674j4oO
         SXAQ==
X-Gm-Message-State: APuU4Z94KTLKzCm4/MA6uQ/y9/+3dLwFzKe1KFjoWB0ZRrMfkTuq4d16
	rqHd3pJjpLQRDDi3QYe0DScrNN+3gmlyUd8s8f64CRyHFkxgDzLOaOOgHPK2IqBhkE1Uy6BoUN2
	renjWkAcYQd9smgFBCfTLBM7+QQDC3EH3rWksGSvwzNFXhZbc1Z99LRIIKEuvpNKkSw==
X-Gm-Gg: AZFdTZd2CoYRM92uUFVYZVODx6D9DrEIhZutXtmtotREigFIxdOnMH17CqbncGClOGJ
	3uKcwPsIGG+bD2yL1JObohc75VMJRmEV5I0JdpQC7TL4UPIWBj16Y8LnHbCsE6FRdBbMQzgki0u
	1eos3o4wTsvOZF6ERsUdfN0UTLBbT5mq08w2DmhcJhZXj/1E++f5OHrKvhu1BqY86iJSVwGypqN
	W3jnwtsBB+UYFHuWsqZS5JVKGRGmJDA1EMsfH/Rzo6vjBzYFL9NQ9FgZS3/oS/bwWL3rpftDq7U
	7nUxi6vWeSB6xiIyS2kVucSKgoZQBFOyXKusdWd2e3Ervk0sRfEt7Bmev/53MQRgoY50g/KgatM
	p56wUfSmFqCd1W/W4gPN/uxL8lKe5sVzklCHo7RnFqy3A3LVW2fxwDHdFQxYSWtGmOSzx4oMXto
	VF7A==
X-Received: by 2002:a05:6a00:1301:b0:881:be70:4490 with SMTP id d2e1a72fcca58-8c87c38b63emr32577273b3a.28.1796022837524;
        Sun, 29 Nov 2026 23:13:57 -0800 (PST)
X-Received: by 2002:a05:6a00:1301:b0:881:be70:4490 with SMTP id d2e1a72fcca58-8c87c38b63emr32577260b3a.28.1796022837038;
        Sun, 29 Nov 2026 23:13:57 -0800 (PST)
Received: from hyd-e160-a52-3.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87077fe3fsm17660310b3a.4.2026.11.29.23.13.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 23:13:56 -0800 (PST)
From: Gopi Chandra Sekhar Reddy Kanala <gopi.kanala@oss.qualcomm.com>
Subject: [PATCH v2 0/2] soundwire: qcom: force runtime suspend across
 system sleep
Date: Mon, 30 Nov 2026 12:40:43 +0530
Message-Id: <20261130-qcom-swr-system-sleep-v2-0-4f65a868813d@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAHMhDWsC/4WN3Q6CMAxGX4X02hE75/y58j0MFxOKLAEGK04J4
 d2tvIA3Tc+Xr6cLMEVPDNdsgUjJsw+9gN5lUDauf5LylTDovbaIqNVYhk7xOyqeeSJZW6JBkdF
 oTGUvVD5AbodItf9s3nsh3HieQpy3Nwl/6T9jQoXKWXTnQ23N6VjdAnM+vlwr9S6XAcW6rl/wn
 SPQwQAAAA==
To: Srinivas Kandagatla <srini@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Bard Liao <yung-chuan.liao@linux.intel.com>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>
Cc: linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Gopi Chandra Sekhar Reddy Kanala <gopi.kanala@oss.qualcomm.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796022834; l=1921;
 i=gopi.kanala@oss.qualcomm.com; s=default; h=from:subject:message-id;
 bh=FaWlMqAeNgpyM1Q1bQyvXnyDRPTsQ8H/96/eZ0zcBdY=;
 b=R7IKaT6jvgyJpJ7S749Fnb2R+5ieX4QTYIzweSq2uLqFU2MBI+H5NVBzYQbAuWWW00QIEP/of
 cwmzuzvotysDX2nKpmZS7dxfDJ0llRLA1SxuX+InkquFmzHcGabdNW6
X-Developer-Key: i=gopi.kanala@oss.qualcomm.com; a=ed25519;
 pk=4bCmbkbT6dfZt13k29qAL6yx8zUQ6p+yOdkRBH8lzXQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAyOCBTYWx0ZWRfX4LtdEXZ6BzdJ
 SDpe83P3xswhwwmzV9JdD+VyE7Mf5JYqEylJjButuZTD4BEI+7hwnqeW7lA3EnLxomm7xg4eXAK
 VLp6KUY/SK/7qfcyawR+IeP49UWVeUm18IPThmNI/y26INjM6RLc6NQKm2j40ZT8eoK6366tKj8
 ozMU5EvgpRe9YZ29UUYLxjmrnw+/BVyDnACgfUgStaHcRunTo3qAMUdUyyCwcb11+vHngvWYDun
 U5WqieY6ZTEWerrf4Y0iYWbuUMqdusMacHwY8zVPYm/XRHcVqeP5hhrrEvmr/PiNyj/9uBz4S0N
 17cMbghrfdaoi/d0giP+zTcq8JmwCoq5WiXSUoY5iKcbf5p0PrU5rX4TGyeRF14/+GXjfudJaVN
 HopTn4F0YGohJGUlxVr6fr7djb/CmShRWS1KTBQ9J04fKgc3P24tXaJSK8uCanQskBUefhcaHZX
 iCaqTjxWcCXqM6nhzmw==
X-Authority-Analysis: v=2.4 cv=Dv3Da2/+ c=1 sm=1 tr=0 ts=6b0d2236 cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=lf2SAlmimfXzYKA688AA:9 a=QEXdDO2ut3YA:10
 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAyOCBTYWx0ZWRfX2HZR9fVIrVqo
 YD4eoQ3xmNA8z4tLxWlhG6Os5eL5CL4/bWayEJj2+A3bSSABuIJqf80e/nCfY0SjiBEwkJTnLi4
 FWSN6PrPTNkJl49VUES3XPldcmyObxU=
X-Proofpoint-GUID: C6pBshIL1X4o7j5oTVWXs_bEoLcpkIHK
X-Proofpoint-ORIG-GUID: C6pBshIL1X4o7j5oTVWXs_bEoLcpkIHK
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 malwarescore=0 adultscore=0 bulkscore=0
 phishscore=0 clxscore=1015 lowpriorityscore=0 impostorscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300028

The qcom SoundWire controller only has runtime PM callbacks. When
system suspend starts while the controller is runtime active, it stays
active for the whole suspend, so the bus clock and hclk keep running.
On Glymur CRD this keeps CX and DDR from collapsing in s2idle.

Patch 1 moves the PM ops to the current macros. Patch 2 forces the
controller into runtime suspend at system suspend, but only when the
bus supports clock stop and no stream is set up. The no clock stop
path is not changed.

Tested on Glymur CRD (WSA884x speakers on two controllers) with
next-20261123:
- s2idle entered within the autosuspend delay after playback: both
  controllers stop the bus clock and gate hclk, and playback works
  after resume.
- s2idle entered during playback: the controllers are left running,
  and playback works after resume.
- s2idle entered with the controllers runtime suspended: no change.

---
Changes in v2:
- Add a patch moving to the current PM macros (Sashiko)
- Only force runtime suspend when the bus supports clock stop and no
  stream is set up, as the no clock stop resume path and set up
  streams are not re-initialized after a forced suspend (Sashiko)
- Leave a controller that is already runtime suspended alone, instead
  of disabling runtime PM for it early (Sashiko)
- Link to v1: https://lore.kernel.org/r/20261112-qcom-swr-system-sleep-v1-1-a61a83f6475d@oss.qualcomm.com

---
Gopi Chandra Sekhar Reddy Kanala (2):
      soundwire: qcom: use the current PM macros
      soundwire: qcom: force runtime suspend across system sleep

 drivers/soundwire/qcom.c | 46 ++++++++++++++++++++++++++++++++++++++++++----
 1 file changed, 42 insertions(+), 4 deletions(-)
---
base-commit: 3191063649dbf7c0d0b768e1f3655e4c5fc6edb5
change-id: 20261112-qcom-swr-system-sleep-e42144d69ecb

Best regards,
-- 
Gopi Chandra Sekhar Reddy Kanala <gopi.kanala@oss.qualcomm.com>

