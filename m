Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798095748;
	b=G92uyRcsrcS+Vqg+H+K3BuG4byhWMjsEKFKeeekWAOwQj3KVMJIqdSRxYTfSApk6AtNn
	 cJwlonGpbQr94OkCnJ2/u7T4mB9ZFCQFiRWhq986ftBYU10pni6zKjKv9qA7xnz5rmBcK
	 SS81Jvih4u/kWzEJZrgPPKVEBxgsgbZvuUIdCcRV1asz7Zh4rfIeJY9jrj2vOvhVkZD/t
	 QOuOqCnVkAFx9lBSzei44H7muswt8YRpSBCPym3ZUDCnGKym1Upz4e45EY8rM9PjdzwQ5
	 1xUNOYmPvoxnlGlgkKUcz4YSReKfMIDavLgCYakkx34GjhFD0utIO9wVP1JZ3vK6hFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798095748;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=E1dv30m1MXoUP0f+wHdZZvxOkWOU3Tb6XAc2oQSlRZQ=;
	b=r9cvKIh96b3xaB04im3ilEj8aMa95LGKpYRpjhqLhfP649G7R+u3ZTdVgcyOx3hKCrVc
	 HDyAq1F9P3wqXOb0VcYIa92Nx7W0n6TH3a/6XOoghR6kb1wnh3J2QYrzz/6uluSUaGxxe
	 3rGkWLh3mm0UpIuiKVFgItC1V4iN0uNKMcsF0mwrHe6QX0qhP5v4IoljcjUqlwrnuXv21
	 nX3wfsxChzlHUV6cUk0pgWIL9a8poNd/XU/hIZDuovQD+g8ncTc15QJBwd7SFZdyfATTB
	 kNyev099XDbUYssjlN0rrBynMty2g4a+9UXtx2CAsxNoXO9CtKw3rz6ckJAyQQ9ZFSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lXowvvXs;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eFYrYRMW;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AC2C606A320
	for <linux-sound@vger.kernel.org>; Thu, 24 Dec 2026 07:02:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7AC2C606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lXowvvXs;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eFYrYRMW
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO5SVV13860171
	for <linux-sound@vger.kernel.org>; Thu, 24 Dec 2026 07:02:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=E1dv30m1MXoUP0f+wHdZZv
	xOkWOU3Tb6XAc2oQSlRZQ=; b=lXowvvXsV6gbw7CwwQ3w9hQP3o24pyZc9MUOic
	4UEonU9KelwHL09BAqALvnAthSyLqHA/iBpdb/iS1dBZr8xKn/uLVOto86+9H6sk
	/xOgba7932TWNWkz17Tty21RPrj78hzEVDada6Z+KmyA8WOmKGwGhA8fzhoAkQRm
	5MiFou/psEfwCyWKaNrrp0g2mpFQo9OGE8sdCKPSydFCajOYfhSpl45XSmx+2zM/
	i9V49RsCmfDpNgsn8JwOgpIXcdM756pEK/TIL8/pHGMbjPduziI4MsRfo8rLUyJA
	jMW7P2XloZ+y6fairklQlLhf4A7uEMswBjUDvZoIUqhAaQLw==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrmb2hpgp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Thu, 24 Dec 2026 07:02:26 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b9c903836aso2189817a91.1
        for <linux-sound@vger.kernel.org>; Wed, 23 Dec 2026 23:02:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798095745; x=1798700545; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=E1dv30m1MXoUP0f+wHdZZvxOkWOU3Tb6XAc2oQSlRZQ=;
        b=eFYrYRMWxD88fEleGaKrbMwfWOt/0cf6kt0s+kkDyu7R08IV2Ca5lxTEfgHtKKHQbE
         EI7tTjn9wXbpOGf0RdYdbbDCfpeS7cIJqqhq0+ouaPh6kh6sSCONzZoo+xGra87HJFTo
         nYKE6QVCzja1yNSTR3WXlYJc4+X5II6Q2nkmBCOtZskeUuSpQm2YjpGyIacidzzXeRM8
         KGwYOinv7DUYi9I9Z3w+ufJsQ2adXQYNiQJXqhKbzue/FbeRkpPkrExTYz2CNxfIZ+a5
         RJgBuW4zLJqz/zKdljFpNEvzA3fatqKbpP2IwLvTbqT60Lbq6AB1RrlQ4FSNRTVGV4lZ
         mtEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798095745; x=1798700545;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=E1dv30m1MXoUP0f+wHdZZvxOkWOU3Tb6XAc2oQSlRZQ=;
        b=TJ/u2Gjw3Axo8Fd17LTbO+lxVY8s/r/8t3f7sT6rq9+F8ndbs9h/z/QFGXM596YzWt
         /Q9aXAePnUFMW8guwiglWJ9CgqaTfqIhHMBjvFSWWayt19H3V5aK4JsULldA9/yDVDsr
         MRVhZm8pynNIxmMkB1PZfQQLhq2Lu/Ml0XWR4nk70Wd7bhAYCyNRRjAkTHklRQHlz6Eh
         2Yz7VzG7kdq0c4yVoyEJXjir1PY5glOMdPrXzjrtl1WbyZSC0F8Z7m+enjd7wS+INkuH
         RpBV9N9YbG14VCeY6ogIkziQ21rsS8CoQ4KlKw7Rgqy/LWYnT/8NSZ0hRxMbyUbCJCKf
         dVxw==
X-Forwarded-Encrypted: i=1; AL+hErE4sWU0Nm3CuDxm11xoP/l56bna4H24KQtLokGJuHHnTBFNTEDUJVGMtM1bEmb6ykINpG0L/Xspdj748Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uEIYCVms4fykHz90ZEgmH4Ydbi5JXpjNRg3wJZ24pH0JqWDPYrR
	9+InELdZwq75JLo46CZIopEkHoF/txbt6cgWYXBWwI1O0TIZjspY1ADFgh3w3wxgc7pSXPCRISS
	td2bKoPtj0unj8q1EtXXAhDrxVqLPeuAmZZHbjGtyAUt+m+1r1bzho9dMTdwbateSmg==
X-Gm-Gg: AZFdTZcK1ibtiGiHInVcwgb938DEN/MYoIj/29dmDbc+TKfNMvVWBt+tdly+aDgD5eZ
	RhKfuB0IPFyd2dmPtE19d1N+UvOO1/wumRJHPPkp9MNK76IrQ6Qrqj69oOs0Bx3m+r1qg/x1fP8
	8aZp43T67YjM2Jzd5m4yJoJ+j5pxJgzhm354cb4dgHgmJa6vhKRwWuSs2OQ5wCUUJLQCKEYRllz
	lGlAvNSeqZFBdpeyxks4v0fUeYHyE1gFaEzJMLdrUB3yGTsL8Q0DUolYyuSjd5QaNVWXx5bJWiM
	Yixw/sYpztLY/Z2jhY4bkiT9InTuddE73ghPfRszZ517tQ8DTL3Y/F1kmDSHPqEs+w0wmzm0kFV
	1NEU8YPy3eW43gM7xGyVNtEkkp2EFatZo/vazqS7CTjbg0NjG/L53pcj+Ldv4k+yzt7tnz+AOWP
	6yoOiUfmxgjTURoQ==
X-Received: by 2002:a05:6a21:610f:b0:42d:6bba:ed3c with SMTP id adf61e73a8af0-4306c77a7dbmr6341049637.31.1798095745330;
        Wed, 23 Dec 2026 23:02:25 -0800 (PST)
X-Received: by 2002:a05:6a21:610f:b0:42d:6bba:ed3c with SMTP id adf61e73a8af0-4306c77a7dbmr6341017637.31.1798095744826;
        Wed, 23 Dec 2026 23:02:24 -0800 (PST)
Received: from hu-raviravi-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d08f7c0sm13001120a12.1.2026.12.23.23.02.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 23:02:24 -0800 (PST)
From: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Subject: [PATCH 0/2] ASoC: qcom: Add Seca sound card support
Date: Thu, 24 Dec 2026 12:32:04 +0530
Message-Id: <20261224-seca-sndcard-v1-0-5591d3c2f757@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAGzDLGsC/yXMQQ7CIBBA0auQWUsCk6ZBr2Jc4DC04wINo8aEc
 Hdpu3yL/xsoV2GFi2lQ+SsqzzLgTwZojWVhK2kY0OHsESerTNFqSRRrsokYnY9hOucAI3lVzvL
 bd9fbYf3cH0zv7QG9/wFRnkZicAAAAA==
X-Change-ID: 20261224-seca-sndcard-dce201a849f8
To: Srinivas Kandagatla <srini@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Jaroslav Kysela <perex@perex.cz>,
        Takashi Iwai <tiwai@suse.com>
Cc: linux-arm-msm@vger.kernel.org, linux-sound@vger.kernel.org,
        devicetree@vger.kernel.org, Ravi Hothi <ravi.hothi@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAyNyBTYWx0ZWRfX52rzFtCxw37i
 PuM2Yf/Estow2izqwC9CY9YsirW247kwm+6KVAJu7SLOjou8fKKLQLxUCEdLkOz4UTYHGX6A/78
 roQS0AItBVcJeGdeCa3cplZ5JLF1zqRcMvF1M2SpyuQLACBFr6pt84TznLLaPcWzbbiI3na3oav
 ysdAlFE5jnMcmQ2GEHNIEnCk9HHoJ9LAYmejQLAWrV9uOIk6A0H0Bmq/Ih2JSLox3YqxXWXZmnX
 xFVqbjApGgd9JA7QJD8WyzZy01q7i0KCcWvA3E3xkUSN+cc5TSg/02Hu1B2R/OfELga31RsU+uN
 z5eQ85lvVBX3U1FsaJbVmxd90ue5A/2rnQfTds2OQEZToNsKx3laTAjzaaCmpn/5XS5Zy14c6sj
 tw2+6gscE5+ZDc0HIEvDsXL1tiklMtUxQ/F2IrqZlBxJ5tj5NCRwx+A98zhNuPLL1MNl7Ut4AyP
 KQgH9A1VJiUu8PRnHLA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAyNyBTYWx0ZWRfX/zvlC9OXYDZg
 AoYJZwRujE8JhQ1ihoAVFxsZrTzHuP4cPC4V+GlLC1TxHcmug4b9rmLNNYiFCaTErXLi5XPBpEu
 wUqTKbJp5MQsoyP0b9dUBJb+YAf0OG0=
X-Proofpoint-GUID: pXdb0kF_E11zHxJAmjfLKoPd8bshLTYZ
X-Authority-Analysis: v=2.4 cv=P5ivFSAu c=1 sm=1 tr=0 ts=6b2cc382 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=BrPW5F8kOPuCRXxpyPAA:9 a=QEXdDO2ut3YA:10 a=zgiPjhLxNE0A:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-ORIG-GUID: pXdb0kF_E11zHxJAmjfLKoPd8bshLTYZ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 phishscore=0 impostorscore=0 spamscore=0 priorityscore=1501
 clxscore=1015 malwarescore=0 lowpriorityscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240027

Seca is a derivative of the Nord board and carries the same audio
configuration, so the sound card support closely follows Nord.

This series only adds the device tree binding and the machine driver
support. The device tree enablement will be sent separately, once the
binding has been reviewed.

Patch 1 adds the qcom,seca-sndcard compatible to the sound card binding.
Patch 2 adds the matching platform data and the of_device_id entry to
the sc8280xp machine driver.

Signed-off-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
---
Ravi Hothi (2):
      ASoC: dt-bindings: qcom,sm8250: Add Seca sound card
      ASoC: qcom: sc8280xp: Add Seca sound card support

 Documentation/devicetree/bindings/sound/qcom,sm8250.yaml |  1 +
 sound/soc/qcom/sc8280xp.c                                | 10 ++++++++++
 2 files changed, 11 insertions(+)
---
base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
change-id: 20261224-seca-sndcard-dce201a849f8

Best regards,
--  
Ravi Hothi <ravi.hothi@oss.qualcomm.com>

