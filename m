Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797537000;
	b=0A2FHzde1iAv8ds8tGqoZbgzDtYoqfIhfUB93/MCM5aIu1UsqL1BT8qoxB3Hh7fws9xW
	 WjkeAqCiam7rO7NfhZPjr0D7f6TGOZ5EnAsrZvpiXOoPM7HBKZJ9MX7c3DOmdjePPqyrH
	 SxBnr1qe+VrbEpzXyjjGSrT8qmSLIvwD9tmSZSBX3lQ3eiCnxZ5D+HA6JCD3/ZXGK7/jz
	 wFEIN4zK/iENTeGBJwK6h9R+rJWN2yJL2XJGgAehSyz7OE0Ixesz5Iflt3J/4Avvwq6lf
	 yvLTH+iCt3CMGbijFtqW0oQJo4sw8gkwp0gbnUodiXm/OuM353uE9JdwkKl+vVlEWew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797537000;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=wwb7caKO3huHEW9n+Of0NnaHQofGBLOn3yurYi4s1ZI=;
	b=FgViTXLPGfw97HE0t9EqO11Hcw7WzVakOAIccHr2tjlyQxNEszp8XU2HnKSoR4o5FlaN
	 TcZYMCcETzGN5KVvkCCexh+QPPn+cSCgJ9it+rqsjRGi5oxy9U6UzPsg6dWDrGHUNCwLv
	 vprKZLEJRsKFVls/Y7vi4KiGgffBrk0izJikeHytuo6g9tlhNalPrKmbalnRDi6M0AIHt
	 EzIsSUb7F4zRzMQ1DUBjNdLkzCITp/A41mz4mSJeXNms1Unb7CodP+Ns42UFGEpGljgmG
	 NKW6kEtO/QN16fjSwUoorUIt6KjfNic7koixMPyZFjku0zD33wngzbwW0hZpeVK1a6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CjC4ODUc;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JziEkcHo;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D114C606A323
	for <linux-sound@vger.kernel.org>; Thu, 17 Dec 2026 19:49:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D114C606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CjC4ODUc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JziEkcHo
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHJlvac417554
	for <linux-sound@vger.kernel.org>; Thu, 17 Dec 2026 19:49:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=wwb7caKO3huHEW9n+Of0Nn
	aHQofGBLOn3yurYi4s1ZI=; b=CjC4ODUcVWOSzkV/qrY3zEqNfc8KUdKyvPYJAJ
	CeUk5xkl8R3LDUSD5GuXNiomGhuXMu17BPjPq5PLFlHBO/hYOMhc7rApD9+3znP8
	Vwr2NDBz88vgDAG/J5oaEUo84uLsvDMoY3U1DTofX3vZZIJf3c8yOhLTUxc9YHD+
	69oNOY0Ajkx6R74HwyyWUk6CGdoUm+6fS6KwHv8m59g24HoQbkuHgz8FBJ8Ptro+
	c95/jBN2GvwNntA0XP0HS0/ujYT4YL1Lb2AltJmu6w6b0PcZmRpiCL2bpHx76gJ/
	xM9rpsiH0DHBeqW1nPJA5ILNGqC75QFG8VUkxPeDfvMo9BtQ==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp7a81ja-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Thu, 17 Dec 2026 19:49:58 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94c92342b0dso164100085a.2
        for <linux-sound@vger.kernel.org>; Thu, 17 Dec 2026 11:49:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797536998; x=1798141798; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=wwb7caKO3huHEW9n+Of0NnaHQofGBLOn3yurYi4s1ZI=;
        b=JziEkcHoEt03E+agTCBf26Eo6Q0olHbgEROpHYzzKYX+IKvLTtjqkBy77k3bVdaL/O
         kBjfQ6xXKoDXi3UQGsxOFLcZOocjdPBBwcE/Qf/DtoPrvfT3veEvsqkzlYZxcxi8BYUn
         3pxUXIyHdXyPEkvsLILp6yvMbfNuNhqEYqGSOsAfO0A0VrDizxc0lNHiZM1wE0FjgRHv
         FuymlVJV/71aINgS/J9c4DlkO0VWN74V023iDq8hmTzC37t+gjR+Nrfh92WR3FZEMr1U
         6cHwi8X5x4Gy+TeSvDGcHfdj2mMp7rtlEIFVqIABSZbkZUs5sWBhzMC2EK3uG9I5bBUc
         uvAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797536998; x=1798141798;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=wwb7caKO3huHEW9n+Of0NnaHQofGBLOn3yurYi4s1ZI=;
        b=1KT3a6tnomyQwwsiF/AU1JpE+LrYiso16FKVF7dCnMDiYEwKbu0Q9+tk+bZOiH314T
         ofmsHRfK+jQuFEENS+2wseDcH38IdUIuf7ct4cYDETwUthF7RKMXd8Za3yQM+PzhP6m+
         h7iVxlrLXvYlxGWIuu19Jn5NyxZnx2afqYi8FwJUqeV5M8ejqhcDAtvv5Y6WTF4fnpWa
         MMTLVyYUVCd1jvSTBBDhJwa2b5ajaH8XSRWXGzXrsf0rixwOeuc3gB48nx2E7jjGA+Lw
         h4+9geKo6LjCpqixsASNZuQaE8WMS88A1W1zZdlCjGG7ZUT3CpeVfjIpU2rOroTB9iyq
         F83Q==
X-Forwarded-Encrypted: i=1; AL+hErEeTtzi+pW3l8EOnMcjyifz1Lz0pNTgdDj2C88U0nFraF2BPVeTG1LB3rjCdu2gJVRIVl2hSsXdypJaGg==@vger.kernel.org
X-Gm-Message-State: AB4q+uGOiK82SbvbdzUWpwSbWW/3Qw0mEOfr3KDWYOBAXracE5leIrf/
	a39RS+Z1dJt0jA8rbaVMuzQ76l55l/HRYMdr40dwyw/YRycX90TUbPvwbXG7p8dWmMfdCNl2g83
	Ploi/ur8EUjYOHwTQzWNAjCH2Ng3VgxvRbAmurFpgg9U3SRbgEtnasf23iGiRA68I0g==
X-Gm-Gg: AZFdTZc+eFVsMkW8sYgMHTkfWEIBOIBqbVgQMUhmlObV62uKZkZCazvINbSMxwhd7Ni
	uz/ZT+JJ0s5o0tCjQndGDjjQlelnTkJGaNlaentmRyFtReQgn2RZ3L0lF2HpsXSvLnODVFKp7v9
	PVu7Ppcp6/p4ZqWNIvZxXIZwbzlAfDbfHhfnKkliyykaQ1UC4Pa9O3pDJC2Jxn0rYqpS7cpUTRD
	pYa2YnsspaZpEu9p10Et8on6M3n4OVwbLj2U5U/mGSTIVpJfTj0Z67elDhHIoZKfRsHXfpcntEv
	mvVUgcO338gtBoL6TcInK7EsuvULDc/PR4SQYAbN/ObnKS8XNA02Q208Q7zYMBy1xfuOytSwgiD
	NGk71VUbk1vBLcLRa7LaTCeG1fSZu9kXxmEh3eckugetrJdZVYT9LbVDq/wcd+ZtOj3OyBM6o11
	tjSY4z1cKDB4c0V+cJ2bJyzNXG+bWJOvYzmFR4nntRs4jPiNzmyRWXK+/cIqk3jMlXCKVxJn9D
X-Received: by 2002:a05:620a:5396:10b0:94e:1b4c:1d5 with SMTP id af79cd13be357-94f12e8f8f8mr390501785a.78.1797536997754;
        Thu, 17 Dec 2026 11:49:57 -0800 (PST)
X-Received: by 2002:a05:620a:5396:10b0:94e:1b4c:1d5 with SMTP id af79cd13be357-94f12e8f8f8mr390498985a.78.1797536997264;
        Thu, 17 Dec 2026 11:49:57 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c565aad5a4sm292560e87.19.2026.12.17.11.49.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 11:49:55 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Subject: [PATCH 0/2] ASoC: qcom: fix PCM streams on MSM8996
Date: Thu, 17 Dec 2026 21:49:51 +0200
Message-Id: <20261217-q6asm-fixes-v1-0-ab9729a54e64@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAN88JGsC/yXMyw5AMBCF4VeRWWvSNgheRSyqHYzErYNIxLsrl
 l9O/nMBoydkKKMLPB7ENE8BKo7A9mbqUJALBi11prRKxZoZHkVLJ7Kw0kgnsciTtoBQLB6/IQR
 V/Zv3ZkC7vRdw3w9Rp0LpbwAAAA==
X-Change-ID: 20261215-q6asm-fixes-c0a0d0e984f9
To: Srinivas Kandagatla <srini@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
        linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1303;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=ZwAPSlmc6VeG8jU/k26l9bAgqRYD6cBgov6k3FF3xZU=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJDzh38Vch2sU8rAEUePAh4/molkrJo2aKBocO
 IsuulEbPKKJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayQ84QAKCRCLPIo+Aiko
 1fd6CACKeCZ6OdMTrp+e7RSYXKPmPqE3Li15vJ/eKbUA07eYwbd1uBCxIFVTMvLQ/uB1jCBkoct
 25m8D7MyNrt0iasbp1aDVyJ0BtX7EMW5X8VPHMoWizuA6b70lVWKCre7z620uhifwLTTYESae67
 b7yrhLCLTDI+oYfxUpspU9JSjXKWlnvuqgEdrAnKJ1Mu75QFGGRuXn3HEFV2kFWNpBxcFpm7RNo
 QDKV3vn57zBxeZND48mhqFB/ILIRNhlFe4sZLa11PzjmSflzaH/wGElqpfQEeMcAUDLMKm6QrD2
 UCMe54mjYi4vo6eGShRpJ/t/aYAjvmXSnMDZKeqsLE/Fht/u
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=feo4WEQF c=1 sm=1 tr=0 ts=6b243ce6 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=-Y9ClikNVa_QpjoOmy8A:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA3OCBTYWx0ZWRfX6n6ouMbTe3uw
 Z7L5ZnJbqdAltyFKRaCBPlHAH0GxJvj5Z8wD/cHD0QC0qQnrioIOqPPUfNVJTahJ2Ng3H7i4dqs
 5k8tKQCBPCPgEPAG0h1FfL9o0lBanUY=
X-Proofpoint-GUID: D2TuOiSgrrMsIsEmB5MK5XQYsBX-KyyJ
X-Proofpoint-ORIG-GUID: D2TuOiSgrrMsIsEmB5MK5XQYsBX-KyyJ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA3OCBTYWx0ZWRfX6D0/Vb2V0sMt
 /vXL3rp6rVksK3uOkfoPL0J7uCPgQSRZ/6k4AlV64ewpmMf1YezPpmysA4/VYioSA1L8lD4PglE
 NpGZH0VHBkCxuPT1SgnMsmYyn+EOBwFtWymAvCwuXCrxh4mpmRPmBmO55vx91pFx0XAwx5g8br6
 hnw7My9b3ExMjh7h84NALOjHVgqMpAfbMBrDOALTWD4ket3/MqfTM5++b0kXP4Ftt4ePVa3K7DN
 +ZPWcGs0+K84Nj1mhgV1RnRLCDih6N+JDm7NsX+BqJ015Par6K4XU6J6ATdo8YQl2IkfreYVQFs
 bURm/MitRjlwSRFtW9NDOJd5XlR8+OGJScna5oXLLh7BDlnpEd+VrGKmwyzVUKpjE8DOFdXPud9
 y68ncOuEGL5ph48aG8+OuziiII1LLI42KvlB/JmpBikB9LaYAT3LHA4wOMWfPfQm+USWEYYXSKW
 518cO80uqNkym8tzeYA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_06,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 spamscore=0 bulkscore=0 adultscore=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170078

Commit f29b683543cc ("ASoC: qcom: q6asm: fix 24-bit PCM level via media
format V4/V5") broke sound on DB820c. The ADSP firmware of MSM8996
supports neither of the new media formats, so no PCM stream can be opened.
Once that is fixed, 24-bit streams still fail, as the machine driver
passes the new packed S24_3LE format on to the backends.

Use the V3 media format with such firmware, and select the backend format
for 24-bit streams in the machine driver.

Tested on DB820c with 16-bit and 24-bit playback over the headphones and
HDMI. RB3, which has newer firmware, keeps working.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
Dmitry Baryshkov (2):
      ASoC: qcom: q6asm: fix PCM streams on MSM8996
      ASoC: qcom: apq8096: fix 24-bit streams

 sound/soc/qcom/apq8096.c         | 12 ++++++
 sound/soc/qcom/qdsp6/q6asm-dai.c |  9 +++++
 sound/soc/qcom/qdsp6/q6asm.c     | 87 ++++++++++++++++++++++++++++------------
 sound/soc/qcom/qdsp6/q6asm.h     |  1 +
 sound/soc/qcom/qdsp6/q6core.c    |  2 +
 sound/soc/qcom/qdsp6/q6core.h    |  1 +
 6 files changed, 86 insertions(+), 26 deletions(-)
---
base-commit: 7689e5ba871e9f586cf016f475187f3a31f645bd
change-id: 20261215-q6asm-fixes-c0a0d0e984f9

Best regards,
--  
With best wishes
Dmitry

