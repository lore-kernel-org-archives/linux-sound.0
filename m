Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797422215;
	b=iMCaUF9RA+DD3kgUWwWOul2FdJ7Ejr2ynJBAjhjmO16SpXSJmoEl8juyUm6eKK4BiCK8
	 JwvB8E1h3VDevZTg6LadhI3ofcVxIn60imWlZajac16pNeE16/lAA75zhKciDnFCL1XnI
	 0MlFNmy5NEHMjQ6HnT7oyGuxbxYChpO0WbNmCwmcQ4Fjx4kJJNnclLSjl+f+AAVXaVx4y
	 nFL9pmpXH9a4qzfk6umUnJQPAd+Jpgf6dA3caDF28fFK8LfmrLyLmWPy6M73kJKqsZdCw
	 a4WdoqfL+/cJDlxm+ziEvbgGCCiqVjJDojsYEUG8PMrGjfaAX6LYUUEefP2vLS6WSag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797422215;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=xZCkrUloKwiko7Pc2XME+p4JN/ENLn2lWC/ETPpouVg=;
	b=cSBUd0WrEOInAcJKjIGHmA79xvuqjj9g7fO6Lcda4f2k67QXp3hT6jHznJilAL+VTwYe
	 Otcs7WPgs9KwOMsABQze8Xe8GDeZ24NZhFUlwQfY9LarcMSWypiC/XJwicQOhNK/wbDYT
	 gxiTwmFZ0lH1J/Vrg5M6qRedgTCZRaCjlT57Ji06uQ8D/J/GZjhIeFyZpGMI9FNuxC38Q
	 8Bam7oVXoRO8KzcJsQUxXZdYXf5GPLnnD7LAqxYtSrnoF1oaU5k/GXBX5xDT3zu6bm7d8
	 V9ZLBSrxJqntSbI1/gmKj2YW+T2tu50gYYCW1SWnyx4Mbc4VgQtKR4KiKmQlrJSsEfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pop23TC8;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OtnvUOsV;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C4DC606A321
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 11:56:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C4DC606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pop23TC8;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OtnvUOsV
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBbF653909892
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 11:56:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=xZCkrUloKwiko7Pc2XME+p
	4JN/ENLn2lWC/ETPpouVg=; b=pop23TC8nzXFDFwSXnoMLvyzVyuWH5AeTvC96d
	aXXSU+M2J/uifmIw549paO5/bdq4t/Ub1PPD/TLD3GS0zq2SGvRdVn3BEYM+oLAi
	W0FY2ZRXIhATocz4YL1Ev6SX8bg+Hoz/BtG1P3JTJBcuKGwVJFzckW5Dsr8OLKZs
	5giGKi7VykZLdGwmilavBbbc8oF1GKAMp0YNdrvZTFzo+4/NkpalnTwcutZxI2ma
	TKSSEOk4BP2SKDWPOdNp4Rvc3A1+jufpqJ9FczuLZibjfhzhuaHPUfuDdLdAjZsE
	U5MaTiYDeDreZRQx0TrsUxOcGhROLbwMjgtLF8Ix7hdLdnCA==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkgmh2jcd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 11:56:54 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55bb7f70b06so33563711cf.0
        for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 03:56:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797422213; x=1798027013; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=xZCkrUloKwiko7Pc2XME+p4JN/ENLn2lWC/ETPpouVg=;
        b=OtnvUOsV6if7SSj2+PqmVCF3KJRy20e8H1HvHNbXFzb/mVnkhgNoFTRCxRHm6UFCe9
         hPWT1g17xA2OM1eykWroZmZmHBOIEqGvIrwynbZnB4R6vI++4u2Z/IOmpCP1mvIiPvlh
         La2/ejJPSYglVRvyrtU5bRxmhFCTBuqydk7fYF/vvfZsw/YUmoXqzzuEoxSSLBI4AKUq
         0pjfsu9GWKt2Y5Z2B7MJhhjf8OrNhfZQuidRHSIN8FfbvJYtfVvMWD0yoQEtwP0VkmTq
         LBkWma6CPr//Jlj0IRdlZZ/YQ3vkMRz01O3cWU7i3DsCZAfs/rcDAXwM2OGBxnSRhXKB
         PwwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797422213; x=1798027013;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=xZCkrUloKwiko7Pc2XME+p4JN/ENLn2lWC/ETPpouVg=;
        b=URGNmau9GvBjdzohdsTpo5Epyj7BD2pQZXR5E0iJI0dO62Gq4uB+aDFtmkfB+xls0y
         MP2QTEUdUSeWwlcGZHVzzHMM/RCJPPeazIHRvNFFeTMW4KyxwS7wVLSC0zi3Z7JrjCrM
         rV6e0brH7W45BqkJ/PiXbjVgxfHyad9fhhLXuUGhnQb3gHRezPQLs17IQWaA7Q7Pk679
         gbtnpJ16Z02fKueZ4sU9KT0AAJng1VeLyRsdLhCEHLy6Coa2JcBr1rLA/vpujnijNUMn
         X8GzkHlvQbDQYTRi50lc/Lxvbk0b+MKwkFByP60STmUbeMEkiAci8xKEYt1NGVJSIZox
         4jjg==
X-Gm-Message-State: AB4q+uF/yBfl0F9q7wxzLZOxUdtG0JvVJocCaa7IQQHIuX8sUGtSE80Y
	wIMmYw9XWI+d5aDQjyZQrXD15WAis31cx3ys8mDIkPUPMXV/NZHtJQqzIKwMQ5kv9sBOkUgsyhG
	aqVaLcZm1aDbj+EPuiNLWhPvVyqCQX2zrodQ2cA2OrQCdM3kemYCQKPBe+YZcoBDE7A==
X-Gm-Gg: AZFdTZd9DCnn2G+eNHZfgHnKx62SHraBSiyVxELimHOu7AmUSMggXzoYqxLyt08I87G
	62wfYUy2U1A+KDET3CXiA34TEdka7pntv2FAE5+uDvdkEbi2AHe8vKvKaAFi2ZhmDtOgU/aZSKH
	pxs06kby8kqRulT4o3H2NeJfXdoA7gWBPc78nHenFi3qBklPCbsuxod79GagKoOfU8MTIlFy/jV
	hSurUxkz0xAG073cjF6pWxrydppjkwxpOD95dsy9XqEW/z2IV2ZIZzIuc054Fb/GpVJK5VBaqlp
	8CmhTQSlNtz58qI1MZk5XUwkUmebNqXz4m63JAbant5Y6Re3esUF7YTRCvz6WbV+I3/INBvUZJ3
	sjwQKXVh3f29FsMZ3QN0es30zFHIezGftKSVdMPXVT/yTo2Py3poWiKbDRds+vGVuHJ/nD662Oi
	lQs6Dmd4ApjMavDkvRXHzr6YiodYaAuv60vwi0jtItIHPggK3RkFhrxdhR7XvtGLl+VQ86XDR8
X-Received: by 2002:ac8:5d54:0:b0:55e:2f20:a99d with SMTP id d75a77b69052e-5603fe27288mr25289471cf.40.1797422213405;
        Wed, 16 Dec 2026 03:56:53 -0800 (PST)
X-Received: by 2002:ac8:5d54:0:b0:55e:2f20:a99d with SMTP id d75a77b69052e-5603fe27288mr25289261cf.40.1797422212961;
        Wed, 16 Dec 2026 03:56:52 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54040c5c9sm1167706e87.51.2026.12.16.03.56.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 03:56:51 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Subject: [PATCH 0/2] soundwire: qcom: fix the link loss on RB3 after
 runtime resume
Date: Wed, 16 Dec 2026 13:56:45 +0200
Message-Id: <20261216-swr-qcom-clock-stop-v1-0-7ce09519540e@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAH18ImsC/yXMQQ6CMBBA0auQWTOJrYRErmJclOmgo0ihg2DS9
 O5WXb7F/wmUo7BCVyWIvIlKmApMXQHd3HRlFF8M9mBbY02LukdcKDyRxkAP1DXMyENz8q45euM
 8lHKOPMj7dz1f/tZXf2davyvI+QNkU+BmdwAAAA==
X-Change-ID: 20261216-swr-qcom-clock-stop-ef49da43d1ad
To: Srinivas Kandagatla <srini@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Bard Liao <yung-chuan.liao@linux.intel.com>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>
Cc: linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1285;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=XypTkk8PHP+T7ZRkn1AJKoOK4k64TUnBs5CeWuV7jhs=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrInx/u4QTYJwje23knHK7bNOtv7DfVlbT4O2F0
 w3YZzerDkGJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayJ8fwAKCRCLPIo+Aiko
 1TbxB/9gOpaCtTQbbyYurFClmU3IDEPm3y5sen4pGH+JOa+hwaUee0Cs9JUIVMwvxVBrnoQhWth
 rIrQlTO0bc8KJ+U4H47YHlwQm22R9obdFHyvC48QLlaYhNr6XZOCoWCp0gQMOjxG/keT0NpEXCb
 1KAIW2QfjFswn+r3a/k5EPv9u9lNkrUbHkLiBqM3tTcKwKaDUWEe6dMhlMrf9kj9MmAy0t58C0l
 zoxw2HiWdFAcsDMgUcgoXh7dEEqM7A9hITmxLytV4k7TPN4UNzrrbMKZRXT9Ay+Up5xCILuYqSU
 lEAvdMuQWdOtgsdhHLTE3YCXQLwtSZnm8Zl5CGw48q8Ua3T9
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: NV2QAalIUa-H45qMipxl026nxPNxaCQm
X-Authority-Analysis: v=2.4 cv=Y+1tIReN c=1 sm=1 tr=0 ts=6b227c86 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=puTrPNEzAgD_wdQ96DgA:9 a=QEXdDO2ut3YA:10 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-ORIG-GUID: NV2QAalIUa-H45qMipxl026nxPNxaCQm
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0NyBTYWx0ZWRfXwGEsyp1WqpcF
 TX9TgkNH3V0sn3OBJ4rYnGpDXYNz1HvMl6j00xtJsHMNoPgrIiLZX6sRM/3oDnMVLVwsrX598Ef
 3aVPd/8JV2EiKx3PY4oXid8E50ylduo=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0NyBTYWx0ZWRfXxzSlxdKZlD7X
 WVv/zxTEefXlDuzACNFIxiUlcJX3YNQwpowVldNeAHudvVVrlpH4maKlCefVO4GxyaRBBlCho+W
 C3yFN+aoIrNONVjqA4nYAXpW1oC4B9P3m9FfqQM/dEwDxfB2fnk7tspnIp4/5fkihjc+MFtoHpq
 vYP7HuzsdDlPwWWv8aVK7TbtP5zP/nkFChJ2zWBoJXPiazxs85ugWS1FkIXHPnujhCxBYFgs9ig
 fyXqAZPxQFChj03foD/dtS5N5joXDucN6X3QiLjmthtjwfq7KPxkr6Rx12ZOGVcl6SHo9b4uG46
 cJa/js3qWKB+HTvG7qV/PqAT7++31VFc7mFbCG9gEov+/2A0Gt5JDYP9Lwnjp0gTmqgIE6bxGop
 SoyiIaaPVtjgsEJ1zdx/a1IAW0Z9pM9JiE/cMQmAgoTcbiNw57XuZEgqGTea6WcvuWkjhfmwrW0
 WEzjxuan2ScvSuYTSSg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 suspectscore=0 adultscore=0 priorityscore=1501 phishscore=0
 bulkscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160047

On RB3 the SoundWire link of the WCD934x codec at times doesn't come
back after a runtime resume, and the WSA881x speaker amplifiers on it
never attach again.

The controller decides whether to stop the clock on suspend from the
last device it enumerated. A device enumerated before its driver set
its properties, or one that isn't there at all, makes it stop the clock
and skip the reset that the WSA881x needs on resume. Devices that aren't
there show up because the registers of this controller are reached
through the codec's AHB bridge in two steps, and concurrent accesses get
mixed up; this corrupts other reads and writes as well.

Tested on RB3 and RB5. In repeated runs of the sound tests on RB3 the
link failures and the SoundWire command errors are gone.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
Dmitry Baryshkov (2):
      soundwire: qcom: serialize the accesses to the WCD AHB bridge
      soundwire: qcom: decide on clock stop when suspending

 drivers/soundwire/qcom.c | 26 ++++++++++++++++++++++----
 1 file changed, 22 insertions(+), 4 deletions(-)
---
base-commit: 25e3826fd0e2526f64bf8b664a2da5ea970c2ef0
change-id: 20261216-swr-qcom-clock-stop-ef49da43d1ad

Best regards,
--  
With best wishes
Dmitry

