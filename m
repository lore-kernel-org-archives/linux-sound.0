Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796283745;
	b=q49rlns/SdU/t0YPsRMKYmEdaL28F7hGEyNv5sJEtwsEA2vROnl8t7l4sOmzvzhMVI+d
	 36I9QnT5/YIb1qr9Kza81PcEg89Zn/yLVVUHNHTYkncMzhe1Smw/6qqOuhZnxsSsPPupS
	 KFhmzszNUFY0+235M22eDBUVufD0fDvy10Mrhw3c1pkVRIhHEJfFI4e90RQ5LYjB6GqFZ
	 WObCI7q5OaTsiy9dZo3qynIHZ6c/cgTzk/pVB2GH3ndjsBdwaMgsuXbg/F1tXIOFRw6Qo
	 vRbYktOZXhvjCtylNJDIwui5qW9jzYLqoEtd58Se5c6J5WcWqyKyDwUdG7djt98uGsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796283745;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=/cPxGu/LiU3P5aYw/B+A0QOQzomMp7aQJup+0049zh8=;
	b=0dNBcKXBBj3msdShbP+zk80DA0pvl3Y5W1DkoSQWQVTKtudxpsA4Ejq1oys4SdyP2uvJ
	 ojzZl+hgBlrT5pJBdRxTyuQA3MAg7JBWkpWUDd8nEXOkEN68ODxtKK182JY3mft6MeDQY
	 yph4LHoMypl/lS0oMAdjRiggcZimb9iVR3/0V7HIkYYMknuFg+t0qu0IHdoDcnHy53V3l
	 HDO4X6AIryU+XqjnW5DVC6Z7KyBXDCd+Mn0bKONy6cj8Ji1h1h82okxIx05iQ9450cbUd
	 oAtKDjKAEKY5/B03cVyBwsuRzc6ccJhMwxn1sYkpljleq88oxZI8jKbBElE6I8gSgNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZTt6p+9Z;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=M6Hln8Pu;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31469606A322
	for <linux-sound@vger.kernel.org>; Thu,  3 Dec 2026 07:42:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31469606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZTt6p+9Z;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=M6Hln8Pu
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B36kqSE1389269
	for <linux-sound@vger.kernel.org>; Thu, 3 Dec 2026 07:42:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=/cPxGu/LiU3P5aYw/B+A0Q
	OQzomMp7aQJup+0049zh8=; b=ZTt6p+9ZCHkSGw5WK8FQ+Jx8t8c5QWHyAu4i2G
	IP8VwFD9+qnTrGb5opVtbcz4YdAYUf2UGIt8rFw6FP+gFncsuoDwYZ0MLNDgAhGC
	koYcYAJPlsuTgdY3V61eBHLb2b3G6K2w1Ohu3/gea3wF4eVanPe4ICk+Cd13nxRu
	WOJNIxIuUOk9GU/CzNPUYnmVgwMDu6XC73KTPqdvdgAdQM/uhPIAmn6NrchIK7ru
	YrTX6r50fxcXSO5aeUcwa2TnLDryp+lYjUTf4bHD1gJ/F0a5dtA6vFV3fUtU+s3I
	3Uz7prUfS1lSENQPaVF4xeo+WfVbKNm3PsBo0Et1Cf3NWg2A==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb3f286mw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Thu, 03 Dec 2026 07:42:24 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8b7cc3f8a4aso10123332b3a.3
        for <linux-sound@vger.kernel.org>; Wed, 02 Dec 2026 23:42:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796283743; x=1796888543; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=/cPxGu/LiU3P5aYw/B+A0QOQzomMp7aQJup+0049zh8=;
        b=M6Hln8Puf0mC0aB7YBqGI80jd77TktS+ZoGmwXEtFi55RSHMVWli3TCoyG0aDZjE+a
         iZ/9O/S/DlWlLaUDyLv6nyBfX0Y4DTnZUOE5p3U5a8cuPwmmhwQTrD4pimkYbVF3w6t4
         grz3Alb766S3P8VQWEF8nY4cx8Lo/E9abZZr2jNlbvgJp9Mx/s4GRJvRvx4oPZWwKI3D
         LCBhsUs4bKUmuXVRNrBdgxXyJGtoeBeP4JCVK17WfRs4HWJ62uVcuv5FsisAnxAsNJD0
         +d3HjOfooMCobQJ4wqvbmsuzh69asguOm+htZs4s8V5wLPwiK4Vr87O037jWDFTYFbCw
         V/Tg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796283743; x=1796888543;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=/cPxGu/LiU3P5aYw/B+A0QOQzomMp7aQJup+0049zh8=;
        b=tv1siUDH8/zUl5NXGrAVTxm7I06ZiGF+vzQ2FDFC+QkYXyCHR8JE8GVhbeeugsJyZZ
         dG23TeaKtc+gKKktmqUVz9S3u9nbk25PZH0qOOpFyHDrn+enwhLnjX87izp7iKRnE0X2
         BhUfJuJXTbENP0aarmyzw51PT7FGLCFwzCsmM/MvgNBw3azm8S5H/j7HGV/J0R3bhH/O
         vX3P3sVwWi+NLZOytB+NGRJnk2kxcxf6G2oqnkwsBAdZzsMBDRaC0bKNazVwtUU2Aqj5
         ke3vJXi69bH5WGM5B/H/WETPJ9h0JuF1x6fMbYchde+zoNM8JEwYOIV2vTqexsx2Hyqx
         l8AA==
X-Forwarded-Encrypted: i=1; AL+hErH+nu8dvh13m7KJLSBnSfTvx16bwGMy7b3gDUB5OgChKloiSK8ku3SKKuWWR4dhjRFCiFUJKQQy73tlnA==@vger.kernel.org
X-Gm-Message-State: APuU4Z8kKtElYDbR9adwCzSKqvCUK6wf0NM1XvmgvwkqODK7x98ryoRv
	G5SwNmue1i54q8BQLX9J1mfqWj7uvvBh0+pKz6X2BXi7WP3F+upc3cHrCDeK++POVJDOez85ZNl
	hXN4EmFK8CSRPxhNkbZuyMBodmWy/39Fb+LOEaRasW5BVzO1Y+TFYRs5Vx4MW+we7sg==
X-Gm-Gg: AZFdTZeYcGIL4J2NCDx4lgFi8mTz+/hvSCtHEdZN+F9efaHrnwfhLctAfKKnNvFAh/G
	r2bSPdBHbPT9ZIy7TJunNXP33Igal4SPPRkkV0iT+vpK/BlVYv/gWTgWv1CPq/xASXax2oHkT7X
	xMn2oGhVZWO09srdI7RIZIln7Uf4Kz10yoe/55h9pal+RpNg+yj6fcxSG9j0xLdIirbE2McFgq8
	Lc+Cj8XKNrGOLLg4m9MyrzQo/FgiKhHpk9N/VbhrDz8l9NFPsChxOYEZT8X0n42INH4fTYCSk+p
	ywYj7zMkxYndvp2l1rfMcxrC6FhMFi46VjnUFBtlI4hgqFmgJ0Okxb/rpWD8umxRic3lesKR5+7
	4EBlEYu7RpfPFAI5sMXo3NBxiKXML2Yb0AzSemqawjFIG8foJ0bHmkRiql8dB6dJXOqWUdryb2w
	4D
X-Received: by 2002:a05:6a00:aa07:b0:89e:43ee:654d with SMTP id d2e1a72fcca58-8c8792b67efmr45642392b3a.5.1796283743487;
        Wed, 02 Dec 2026 23:42:23 -0800 (PST)
X-Received: by 2002:a05:6a00:aa07:b0:89e:43ee:654d with SMTP id d2e1a72fcca58-8c8792b67efmr45642369b3a.5.1796283742949;
        Wed, 02 Dec 2026 23:42:22 -0800 (PST)
Received: from hu-nandam-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872e45756sm23357959b3a.27.2026.12.02.23.42.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 23:42:22 -0800 (PST)
From: Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>
Subject: [PATCH 0/4] soundwire: qcom: controller lifecycle fixes on
 unbind/reprobe
Date: Thu, 03 Dec 2026 13:11:02 +0530
Message-Id: <20261203-ak-gt-soundwire-qcom-mmrole-rework-v1-0-046ce68c8b0e@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAA4dEWsC/yXNyw6CMBBG4Vchs3YSipdEX8W4qO0PjthWpiAmh
 He36vLbnLNQhgoynaqFFC/JkmKB2VTkbjZ2YPHF1NTNwTT1lm3P3cg5TdHPouDBpcAhaHqAFXP
 SnndHwLq98d62VEJPRSvv3+R8+TtP1zvc+C3Tun4A4Sda3oYAAAA=
X-Change-ID: 20261203-ak-gt-soundwire-qcom-mmrole-rework-49eeac51ddaf
To: Srinivas Kandagatla <srini@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Bard Liao <yung-chuan.liao@linux.intel.com>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>
Cc: linux-arm-msm@vger.kernel.org, linux-sound@vger.kernel.org,
        Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>,
        Ravi Hothi <ravi.hothi@oss.qualcomm.com>
X-Mailer: b4 0.15.0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAzMCBTYWx0ZWRfXyq8XHefNiywV
 A5lngh3LJaodlh1NamKB8UeFMT0sOvMySj9j90TDDbd+ro/BF0Wxu0r5sghZMXrkhY9QM4zl2ig
 kxrkJnTNpgow6mUgV3VnV9twdHtmDvNI+Te58jPigRcCcmfLsmAWsPg1DEIpaGFZvepGUNyiKXv
 OErGf2PCfgloX+WIIto4qwtmM/AgNqovElQpVnpyNNbipysS4GNF2mQoGOkIxgT/+V43calUXyl
 YP6d1g1yLjZhJeCzcL/4z8hfwwvPlz8IHEaSCmsrJFxY2QkbqN823DFV6FtJgBmhVpOeLvgoPHf
 GNk+iXSmsmNoGVMr0RqStUb9a8cSHVyvC4BeQGp7s+rYBN2R3K0m5QdITGDyhMErXiPDjzW7oU+
 zOSPyLiT8x/fGecEKIWce0NXS+jdZShbtkEwqGLbJG7X0IcIN+Bc9WpxYihXTpOcdWkhVnNyqM7
 R8LvlJoxewl6QM6GvHw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAzMCBTYWx0ZWRfX9nSiOddGfzRr
 rTWAwRkf2bmHtT5mzY1MYO/A51hzUNc5T42NdGHrRqELSgOladtC3cj2gN3tAMrizyEEoXcpxly
 qS8734uFWGiGPfW+mvwI45hPq8YY2DY=
X-Proofpoint-ORIG-GUID: AGbX2J-H4chRcn-Lj5xbrA2sf1VzDXIv
X-Proofpoint-GUID: AGbX2J-H4chRcn-Lj5xbrA2sf1VzDXIv
X-Authority-Analysis: v=2.4 cv=QYPzLcbv c=1 sm=1 tr=0 ts=6b111d60 cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=56cff3fVekv5G-tkrKYA:9 a=QEXdDO2ut3YA:10
 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_02,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 phishscore=0 clxscore=1015
 impostorscore=0 malwarescore=0 adultscore=0 bulkscore=0 spamscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030030

This series fixes four Qualcomm SoundWire controller lifecycle issues
seen while testing recovery after an ADSP restart. The problems are
not specific to an ADSP restart and can happen whenever a controller is
unbound and probed again.

1. Runtime resume/suspend can access controller registers after the
   interface-clock provider goes away. Skip the access when the clock
   is not live.

2. The default/primary remove path does not balance runtime PM and may
   disable an interface clock runtime suspend already disabled.
   Balance runtime PM and only release an active clock.

3. IRQ mappings obtained through of_irq_get() are not disposed on
   probe failure or controller removal. Dispose each mapping with the
   controller instance.

4. A peripheral can remain attached with its previous device number
   across controller reprobe and therefore never generate a new attach
   event. Reconcile such peripherals after normal enumeration.

Each patch fixes a separate controller lifetime issue and does not
depend on the other patches.

Signed-off-by: Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>
---
Ajay Kumar Nandam (4):
      soundwire: qcom: don't touch registers when the iface clock is not live
      soundwire: qcom: disable runtime PM on controller unbind
      soundwire: qcom: dispose IRQ mappings on controller unbind
      soundwire: qcom: reconcile a retained peripheral after controller re-probe

 drivers/soundwire/qcom.c | 111 +++++++++++++++++++++++++++++++++++++++++++++--
 1 file changed, 108 insertions(+), 3 deletions(-)
---
base-commit: d138596e9f822033490b2e577ec2ea64f2aa246c
change-id: 20261203-ak-gt-soundwire-qcom-mmrole-rework-49eeac51ddaf

Best regards,
--  
Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>

