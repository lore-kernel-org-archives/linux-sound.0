Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798079960;
	b=CuN9p7xovQOKf8RjEZepz85IL2pCVjqTOyL5zx0p5iscXjj8I6z/Ngwfz9AX30ggNbCH
	 lpSimlezh8ZdHLLK4OETXOlte/Lf5v0DH/M69+tksCiyAW0sJPpg+29os4j73KO6CCNyU
	 waYhaqoa6VtkKZBvh8tuoZNCVDILzmRz/MXDAskhjGravSm3qY29y7DgTXH9fnFwIyb8G
	 bzqKTWe64nFrA5gkLsoC8fG1Kfx+ssAIRWB9Rqudiu6DCSqPj8LWtfEl1OAZOGbLTcmLd
	 Ld0aI8oq8tdB7QdvzrgKH2LXPb+oPZvrmVeByqbp/FXcYkoh3ALhdJaCmD/buRdC3/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798079960;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=l6rdTP8cutXUOoW2DrQDQbWK+gE3c6rK9Ip7EQmP/m4=;
	b=e7LmW07DRH+sk27B8TLvEk3NWrMs2rmWxjSegy737R/Dv/fwANQlmQlvmeGS6YytpsrA
	 QcooEnDIYPOzsOcdHIT0+bCu7haHUPjJRFha1KzfVJyab0PPyCw3WewqEOBQ4IAM7qMRG
	 T86QMbKqAq2hnFCy/BAAKKEnt9O3hKeNbu/AVyrCQhgsW4XcsHyBKI90SbVEop8azey5c
	 2O+GewMP/2eStXe1m/JsjnIJCGHJEmKEhAv8kr6hDaKImIEkGvLSw8dn2tCL6KfJhNhZm
	 rmRVI8wQOwp1qMQGRn962z4dH9qAGE43bGgma58T3wUwF3shXs1SGHqB+PAgV7eh11A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XwERcHbx;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=V+iOAaeQ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0727A606A31A
	for <linux-sound@vger.kernel.org>; Thu, 24 Dec 2026 02:39:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0727A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XwERcHbx;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=V+iOAaeQ
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO1ZwLu2259843
	for <linux-sound@vger.kernel.org>; Thu, 24 Dec 2026 02:39:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=l6rdTP8cutX
	UOoW2DrQDQbWK+gE3c6rK9Ip7EQmP/m4=; b=XwERcHbxSal0ffcUagTh8tmrPyq
	Z2v6dC6eJ9/bP4tQ5yiMdYDQxPcuVNU7jmIY7vl8GGsv9+8+cjve/RPiqKN5RG9Y
	MULvSXMc0rVtT/dWt1/LLbEgihSsYqf9zs7DiaNilwn1nDdPozU7UcTuXn7in69H
	I+ay1FXT7NlWWejsNy4dJxlEQ1aArVa3Ot09aaIFGL+VWP5fbIIIamlwN8vfD6O8
	HLLqrNhvGyPSGBUVynm7v1bU3f3xCb9obyvkMRnjIgo6epYXnZXwHZN8uslm1kUZ
	p2LKmuGlzYwH2/S/FnJLk9bL/DKkd/iftGdAZY4Ne//PAIjaOEc+orDCLDg==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrd4btgjx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Thu, 24 Dec 2026 02:39:13 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8e410e4b8adso1988478b3a.3
        for <linux-sound@vger.kernel.org>; Wed, 23 Dec 2026 18:39:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798079953; x=1798684753; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=l6rdTP8cutXUOoW2DrQDQbWK+gE3c6rK9Ip7EQmP/m4=;
        b=V+iOAaeQi0lHvWCWHjNxXZen6hH7n2SkJtO98K+ubuJ4ikm79GEl82tlrJELzXJ2CN
         /emSY5oHSJ0Jtj3bQtftd9aEsi5pH0lux8XhK1hIjK6w+RqvF5AtFUJGO5TA7b7qIr3Z
         kEQ0J+8jU0y9OMjV65UlSOR0633JBpKdIDeWQmH6V6JPCQ0hi6U62k4Vqd9mpNWLbxWR
         x8gy/nhW+UhMhY536qDKa4fIfVyACTrHNrcXAYV/qMr6ulqKI38bB/XjRj8PvUTj5tc6
         68plKiHyPLqoYX0klV8CvBdk+oN37j6/Jv+8ZZNI8u4yoZ+gPllJHKMuEfrvxC2HAFP8
         JZww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798079953; x=1798684753;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=l6rdTP8cutXUOoW2DrQDQbWK+gE3c6rK9Ip7EQmP/m4=;
        b=1zBzX8pAnYEKRji8l4BPKVYO2jMOY2hjiu9+2AUf9RhvH8jaMTCxNPuG4tvzPwjorh
         7YMz+genMQozEcVbzbgR18PE2wHrW53oIBCXRUvv1UrokXlrTKbOa/VswaN/i1XTo6MN
         Jo2gE1lxKBA4luUUgy6AOwk3HMOiiNKlQ8LAI3ZCVLDH9hOql9COq1Rmzxp2w6jqrbqs
         BmnsXYU5oH9yMJFp+0biZjfN1SngHgO/7PnqWYKsOJtSsHL32y1t8D6nWZ/u1aQdN0+S
         F0lgfWTwdnQv9kQjsQ1ZSg6mx5Am8/ZNf6+cMyc1EPsichqAcK+FHk6Mq2Cxhv83zVQc
         G8ow==
X-Forwarded-Encrypted: i=1; AL+hErHDi4Vm6Xzp76P3Rp6mRMPEpvHjA6cdNH0jhDzm/rp1pjjSdkD2lOoxuGmEoXaQhKmSVl8zTHu3x6uq5g==@vger.kernel.org
X-Gm-Message-State: AB4q+uHQMNqBeDYm9U3DJDOvxB9n+bwAZESNfDlNX1zKqeGGLatiSFfe
	Td+MG+NcIAWJoBBdvDOyCenZTZZEzCBnxrkrGeDxZt5tRCJGXmpfoRSOXHMQqRJuA8yCJS2GtIw
	zmKXcu/3kYNRk2K+o5T5HI6DKkE2WJmcPouDaTMQMB94fd4pVTTzpgVrkPwtu0WOarA==
X-Gm-Gg: AZFdTZff5S1Lt1e8QVzSwSjc5Ngo2wS87+axO8994S85bliP/INcIeQ7hgsZxtw+vfo
	DIKDHLE1lS5eFGY3CRXwphAG4dSwvXxp0HSRJyHjOFUi4R/7lRAmf/g5O00ZDBFso15mD+qpT5R
	EKUhrDbHZsmILgM8/hHSriJH6Sb+E9jqN84n2tFVq8UrshPugmxkvnEMi/SrQ91pGFNIgn8m88L
	GO6iSJpN/sJNG2l0tBkbWeKu6XuPPg4jGi7M+0iV9yhQUyh7Ewu8XxE7nosdGCwyWhj0W6/SeGy
	wawjWw5HxGV/PKtwLvr4LvlN7FoXDloohaiFY5sYmtKpw22EWxfIiMZbisMwOj+88hicDh4sfrq
	J2eRELt0Kfu7V4oD2Wy8hCNCKVNxBKh6qAXCnBLcMThVb+g4G8Rn4W1L+roQHhJdZ7duDxEHzY4
	BY3VM=
X-Received: by 2002:a05:6a00:928b:b0:8e1:f0fa:c6a7 with SMTP id d2e1a72fcca58-8f274c10113mr6558740b3a.8.1798079952849;
        Wed, 23 Dec 2026 18:39:12 -0800 (PST)
X-Received: by 2002:a05:6a00:928b:b0:8e1:f0fa:c6a7 with SMTP id d2e1a72fcca58-8f274c10113mr6558717b3a.8.1798079952353;
        Wed, 23 Dec 2026 18:39:12 -0800 (PST)
Received: from le-cd01-lnx.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246253116sm12043165b3a.25.2026.12.23.18.39.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 18:39:11 -0800 (PST)
From: Xin Liu <xin.liu@oss.qualcomm.com>
To: Yan Junzhe <yan_kernel@163.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>,
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
        Jizhou Tong <fqwqf@fqwqf.xyz>, linux-sound@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] ASoC: codecs: wcd-common: skip the IRQ status read without a regmap
Date: Thu, 24 Dec 2026 10:39:01 +0800
Message-ID: <20261224023902.952642-1-xin.liu@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261212-wcd938x-rx-irq-followup-v1-1-11f5c9ed3365@163.com>
References: <20261212-wcd938x-rx-irq-followup-v1-1-11f5c9ed3365@163.com>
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
X-Proofpoint-ORIG-GUID: 69hF3xn1MMAgLRFa5IeID0l2CmHQRES5
X-Proofpoint-GUID: 69hF3xn1MMAgLRFa5IeID0l2CmHQRES5
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAxMCBTYWx0ZWRfX1Nm6F4yW2T+S
 tW4xLZ8BMYfGeUd2Dk+2LQYu+aS5DNS0G1AtkDv3r6C501qIGh2vh/6gas82ADGK5FdM2QWIBaT
 d0KTbvkPz7JvzbazYDJRL94L8zCo6+U=
X-Authority-Analysis: v=2.4 cv=ANQlMPdo c=1 sm=1 tr=0 ts=6b2c85d1 cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=CCeURvB_Bs7XSXIIBzkA:9
 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAxMCBTYWx0ZWRfX/jSFE3xOB4QS
 UJVwpvazm+jrvIvCerKQ2jBlbJ1UzNezIunJu9neq8rjywgDebirKjEpuWn6PtoyXAi/4R+ywOW
 ryybqyMIvoaHCYYXTcXb3xiU/x52DL3KUO07dU2l9R0sovKlLhYV3gSYoQf35f6K0jLLyFVqznf
 +XezHpvgZ0zgS/vm38NdZmHR0C/9/C5mB+ZzeYcWCkFqM9keGN97WJO02nSCRqhkIyUueeAb3qL
 zz1OJxvlQPwPH/ugd9tAwSpQ1Gv7fVfesCLijxdVq27VLp+5Djp+pMJ9/aRLHKJA3HFu8IUy6L0
 pHHbOKULsk8ISb72I/iSy80RIX39nF8rDEe5IkonESl42YGv1wmQLcVtW5vjai9p4QFWyLON4kL
 jiVpTxipo+gSMmndN8XFBqcx9yRxxUaFyAA6qFhj+LwtQXJKB7NamWF3M4CDNUZEiRgMK2XEFSZ
 fwmKPoA6ZKWNw9FuiKA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_01,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 adultscore=0 malwarescore=0 phishscore=0
 suspectscore=0 clxscore=1011 priorityscore=1501 spamscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612240010

On Sat, Dec 12, 2026 at 12:44:59PM +0800, Yan Junzhe wrote:
> Only the TX instance of the WCD937x, WCD938x, WCD939x and PM4125
> SoundWire codecs creates a regmap.  The RX instance shares the same
> slave ops, so an interrupt on RX reaches the first regmap_read() with a
> NULL map.

Hi Junzhe,

We hit this in CI on a Purwa (X1P42100) IoT EVK with v7.4-rc7, during
audio capture:

  wcd9380-codec sdw:2:0:0217:010d:00:4: Reached MAX_RETRY on port read
  Unable to handle kernel NULL pointer dereference at virtual address 00000000000001f4
  pc : regmap_read+0x18/0x80
  lr : wcd_interrupt_callback+0x90/0x108 [snd_soc_wcd_common]
  Call trace:
   regmap_read+0x18/0x80 (P)
   wcd_interrupt_callback+0x90/0x108 [snd_soc_wcd_common]
   wcd9380_interrupt_callback+0x2c/0x40 [snd_soc_wcd938x_sdw]
   sdw_handle_slave_status+0x644/0x1188 [soundwire_bus]
   qcom_swrm_irq_handler+0x534/0x630 [soundwire_qcom]

The board then stalls and gets reset, so it would be good to get this
fixed for stable too.

On the Sashiko review: the return value of .interrupt_callback() is
ignored by sdw_handle_slave_alerts(), so returning IRQ_HANDLED does not
hide anything. The missed-recheck concern is real though, since the
RX slave does raise SDW_SCP_INT1_IMPL_DEF (that is the only way to get
slave_notify for these codecs). Whether it matters depends on whether
the codec interrupt is also signalled through the TX slave, which I am
checking with our hardware team.

Are you planning to send a v2? If you don't have the time, I am happy
to pick this up, either rechecking the status through the TX regmap or
not enabling IMPL_DEF on the RX slave, depending on what the hardware
does, and keep you credited.

The NULL map dereference also predates 59aebbbb0b47, the original
wcd938x-sdw driver passed the RX instance's NULL regmap as well, so the
Fixes tag should probably point at 16572522aece ("ASoC: codecs:
wcd938x-sdw: add SoundWire driver").

Thanks,
Xin
