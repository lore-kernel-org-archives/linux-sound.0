Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797537007;
	b=dQ07HS+EUTMcszZ5R+e7MAF0LVObxZ9ZRTuWoZDQyG9qLtDa5azBhjN8WrJnNO6g/DIm
	 J1fRCkrBjZT36z32Gk9YW/0cwAqZUSnKV3JW/n287S7hGVmhrA5LX+7OzsKlOoFEvYEHk
	 aKNbwyiPdMeJ9wnAT1vdC3k6wzULGb+PU6RWkksbvJ1mB4jo7RG+mtK0Lxyy07a0FO4kE
	 Sc6Orap045BIuRQyq2HB6HXJ0CXFp2SmwoBpoagYMx+crE//UqkCKvgDYpKgexSgLeEjx
	 OZl1Rphrh2PxtCFcrKTIUjuNsIGU8vTGDPlMclDHU15Q2VRBIMy50igv8B2sqe3ov3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797537007;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=hWWt9I4wE7tVb/RcyEq99tQO66wz3iasO+taGroEeys=;
	b=sW75tNzK72bQBfQnNXOYPJZQGgFaaEDBNCPCevEuDnuttnxIWffBV86lVSni/UrtCz54
	 mwzkEkJLrOs95ksC0c6jHatQzkhfZLQ99QRHGLKo4iaOc4H3aMgwXwodB8K27rHd11ZiP
	 GDNHTxIUVPx335X1bBGT7cdYYhDKyU41EuPxSAUF3kGffAAliPOzjDYdj8UJYe8o5Laac
	 OXnswdhXKFyToVQe8/Jq7aNSqOraxQfRPkLDp5B4wNcwM1jt04hPo+RvYrxY/dNB2GOuL
	 FugLbfzhw9cktHwNIUQSheZuJk85VfV/nTqZ7ytTGGUtm8uf4oOLSpGhTKccB3ij3Vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iNJQntnm;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jliKQ+t5;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 268CC606A331
	for <linux-sound@vger.kernel.org>; Thu, 17 Dec 2026 19:50:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 268CC606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iNJQntnm;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jliKQ+t5
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHJiYW83517970
	for <linux-sound@vger.kernel.org>; Thu, 17 Dec 2026 19:50:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	hWWt9I4wE7tVb/RcyEq99tQO66wz3iasO+taGroEeys=; b=iNJQntnm1WTj2adb
	l2EaoZjBt/idlXIMyZndojf9PmYM4hvVuhRZD5JrgDSOcVve3Px5Cbu1FoUjOJrI
	6n+Qm00tD22vjf4EMz5P6HHQZFdu23MWYVBnpUBg147B0aW7b+Jg+9jOhK2EaKWX
	7+fgoZonecue4RZbAMXPB8oGZYgXeOroygwjv/f/sU3sRXOkdBKjKfhKGnaL9vpJ
	Qe0ACfSINQsWu/G5JiX+8zUUxUBUS6z44Ilegg/TXlv9Y8YXD2AWPhO2/kg9g0Y/
	HobgVKUDckqkqfCDRcfqLkLZPFs83m+IzapR5U4dG+joYkp7ddOWyCC8inhNnXWP
	ukbKzQ==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp5hr0wk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Thu, 17 Dec 2026 19:50:06 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-93f5844e383so211856585a.1
        for <linux-sound@vger.kernel.org>; Thu, 17 Dec 2026 11:50:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797537004; x=1798141804; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hWWt9I4wE7tVb/RcyEq99tQO66wz3iasO+taGroEeys=;
        b=jliKQ+t5hT6e5dchzhdomrbljqRJ4V9E/7ssnrBBkip2mDdt1miZTSgo4r6lRvRUBn
         Hn4vL2At0dVk+gAgF/dTfN0PKN6534/PlBdHINHEx8mJT6dPmhAQZAhx9RRFq5PDGrt5
         XkQWF6zD0uzNXIk1WsjT2yBceUqJxVcDXT0K3QwkgI8ByIZYBkYY4BV4xiC9rMIyQ4kX
         UE3xINvmSdfpmztNMYmohBflhJ1mi6s6j1RclBFmNx5YT2rJ9G4bCUSvFKmPxuv4VyId
         5Q4EPmkGPKotmk9vdUQc+Kf4ZITIIO8DXk69QxjRbNL7H/Yr6/PvxnDsn02Xao3rfek1
         sFUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797537004; x=1798141804;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hWWt9I4wE7tVb/RcyEq99tQO66wz3iasO+taGroEeys=;
        b=Yor4qDb43tAauIpAapZGIBCykXpGZn6mfziuDLMoqGMoTOq5IrnAPDMWSLKJ8H9rxZ
         XdE6xspzFTJqVASIWp3za0r2C1Km/zKN5XQ1FdbRMH9fjRxS35P+Hrukw5nJpTh+AtFp
         zRGo/VCofm6ycxyDgpN7qXc+yFXKDsaOg3BUVr2jTibqwZNpo9hebYx8Wdn8OPMWxbcm
         gjGlDbzV4/oguv/domHc4hazvJFyU3G5xcMNuqboxiz2ea/wC3fY0tCoo+5g3ORZOkSH
         7AaaPjmCIyvAefXzRuCt23bBRozfPIF2MI7ediGlJcJ/uVWHD2njzCFr/T4vyY953zXe
         /wcQ==
X-Forwarded-Encrypted: i=1; AL+hErGppfnntB3JPTKGL9nPf80YcVhwqTCqCDxD6P4LFSOUUIsj9BeSxyxMjmTJz/LMzekUQRZL7gdLVAeMCQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uGx1Uy4pbsdGilU3q4Zal4AGnJK20JrzyNuB3zLRHFtL5xdwI3Q
	HEuQjEDRX1TG/+OHWmMAALkA0Rlz+jLDGhSCijRb9dmbYktalfMZsqzU3+P+WNg3CrBoAntma4m
	j+F0547bI1+lus4JqG0cqI/EmJFY28S8QNJSfXU6AjKYrmNwjt6pJkGnCybTvCNEruA==
X-Gm-Gg: AZFdTZcNRwV02/ekgSedpg98r5AHW+LRHHku/L7iWgXaG0kmo3a/apE84jMYJPMV/t9
	XnqiAowFs3y4enD43bczJCiheNjHx42K+TnI4fTRw99qz/1B3mpHW+2bjo89Iu9Dt0JZu+2pM4c
	GOOJAkSb8PGOjt1uc1ODd8xqsV/uVFELFrRW5IDkcvQdSaBI7+GK1lj0iWeniKJBk3TxU/qpAeg
	vEZzyS8gOu75k2HEvHMnv2ThN0EmFaSn5QrHVMpnGeg2XN1qzAHzrcs4l5bAz0ddw0psDh7OCbo
	M9oUzhtkRF5GXX5bufTauf/08S3BbWIjkkZnrsUVgllKMG7Zhhf81Kgezgwt16JH16oq3yTdmiN
	ZKR3tir3MbqbaOiMyeR2W5r69Sgx17bujGPPhTHQ5kc+I/qRhC5f1Ftn+ATZ4ybvus4Z5fzBCQ0
	csZuFG7X5cc+/dGyUna66SHmO+6wZjxhlI9gI1lF3jXNgLT8MshMzk1yRrznmxtip9O916gGMU
X-Received: by 2002:a05:620a:a881:10b0:94c:993a:82d9 with SMTP id af79cd13be357-94f0ed5ddb5mr390747285a.5.1797537004369;
        Thu, 17 Dec 2026 11:50:04 -0800 (PST)
X-Received: by 2002:a05:620a:a881:10b0:94c:993a:82d9 with SMTP id af79cd13be357-94f0ed5ddb5mr390742585a.5.1797537003861;
        Thu, 17 Dec 2026 11:50:03 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c565aad5a4sm292560e87.19.2026.12.17.11.50.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 11:50:01 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 21:49:53 +0200
Subject: [PATCH 2/2] ASoC: qcom: apq8096: fix 24-bit streams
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
Message-Id: <20261217-q6asm-fixes-v1-2-ab9729a54e64@oss.qualcomm.com>
References: <20261217-q6asm-fixes-v1-0-ab9729a54e64@oss.qualcomm.com>
In-Reply-To: <20261217-q6asm-fixes-v1-0-ab9729a54e64@oss.qualcomm.com>
To: Srinivas Kandagatla <srini@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
        linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1909;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=XP/L4JtUekzUyACWBQ0Tp9MPpFKdXlQcU7h3+77h9u4=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJDzis98DK9MB9TxKH0JkZ+it7syfmdZnIjCzw
 O4dmItcE7CJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayQ84gAKCRCLPIo+Aiko
 1fprB/oC6IC4Tumals9fd+eyO4NlSwyr9OCX1CjoFddiWGDOAjylh+/PS47eMNoyxC4kGlqoCDE
 O3cYY2ThqRRkcSjpR9nAxGImVP5IJ8n54xcxhOQ/5hEtXKRPMTWCfFK/KjyeyZ77yDnHpUXOTXJ
 x92E6H5AKOQEn/LSW0sOUbBLSYhhJ0d+Mxu3OhhnOzLukZ7dYnpiEnEeSv/YYdvI5vrqqIkcMo5
 KHf3YwAV/DT7RUQwUDet4wX12F2afkRJ7s3oGgPuXqfUnoReg7pZlzOx874bfJmkhOSxMyIOSqP
 moyw7Z+cKeGGznqCYiiUQY8h+ze/cnz6SLn/cRPDuph+9jv8
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=L/2I0OT8 c=1 sm=1 tr=0 ts=6b243cee cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=aZISvJXwmE7g5vEM85UA:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-ORIG-GUID: ljM7MAyn0jGDu3PmWH4IUXQlql6ox-Lg
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA3OCBTYWx0ZWRfX1n2+OJQ0FYeH
 ZxLUanpF0Qjoi3r4U+xblg0BVQlJZfmk1bv4Y4iAMEq3un6tf8o1gYeLZovU0Vv8l/DP2ShG0NQ
 VbkqGzatl28PmOo5/xzFimFB1LXUYfW0PUCpy2LT8J0O4j7bWL/PJnm8Xu7rO8Xp+ur756Fa8NW
 G9yFpYabYgigT2/QZUd7IEeJFrlQDv9ALJ/93W8bkVISQiR80Sx1Kxv8mO8z/99pCKGdkwd+RkG
 O8tmVCj4aNPi3NPIJ7GScE4cR2gc/3urrZaXmFAUHJov1D3ro3tzSMJs6FvuC2I8OybMgYV5DQd
 NiXcUZXM4pHKqDIQNmNzoKHFDZaP6xXUdVBV1av6YPj/VnfjAEWMHrsC3sCaMJeQcYpo0DpfWai
 LgW206SrZhLmOuOmhLjBrUeHOb4iwCs+FWTZxGMNASpU9giDa1n34UxEQv6i739e6VqUkhSVA39
 mflEDWe1wtrV1I5E6rQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA3OCBTYWx0ZWRfXxzy1tIZ5OHFe
 qpwRftkBitCsDTafNRc+oeH8qLmVT1lcVN10n4ufOUh4tzOq/Jt3I7WtMyaJwJpvpZL6MIRPhcz
 aObWZG4iGVTddg7Vc0c7DquyBDlSp+k=
X-Proofpoint-GUID: ljM7MAyn0jGDu3PmWH4IUXQlql6ox-Lg
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_06,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 suspectscore=0 malwarescore=0 lowpriorityscore=0 adultscore=0
 clxscore=1015 bulkscore=0 priorityscore=1501 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170078

Since q6asm replaced S24_LE with S24_3LE, 24-bit playback over the WCD9335
codec fails with -EINVAL. The machine driver doesn't set the format of the
backend, so it inherits the one of the frontend, which neither the codec
nor the AFE ports support. The HDMI port even ignores it silently and keeps
the sample width of an earlier stream.

Use S24_LE for such playback streams, as before. The codec can capture only
S16_LE, so use that in the other direction and let the ADSP convert it.

Fixes: f29b683543cc ("ASoC: qcom: q6asm: fix 24-bit PCM level via media format V4/V5")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 sound/soc/qcom/apq8096.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/sound/soc/qcom/apq8096.c b/sound/soc/qcom/apq8096.c
index 9a7cdf02f883..b5863f54e0c0 100644
--- a/sound/soc/qcom/apq8096.c
+++ b/sound/soc/qcom/apq8096.c
@@ -6,6 +6,7 @@
 #include <sound/soc.h>
 #include <sound/soc-dapm.h>
 #include <sound/pcm.h>
+#include <sound/pcm_params.h>
 #include "common.h"
 
 #define SLIM_MAX_TX_PORTS 16
@@ -19,10 +20,21 @@ static int apq8096_be_hw_params_fixup(struct snd_soc_pcm_runtime *rtd,
 					SNDRV_PCM_HW_PARAM_RATE);
 	struct snd_interval *channels = hw_param_interval(params,
 					SNDRV_PCM_HW_PARAM_CHANNELS);
+	struct snd_mask *fmt = hw_param_mask(params, SNDRV_PCM_HW_PARAM_FORMAT);
+	struct snd_soc_dai *cpu_dai = snd_soc_rtd_to_cpu(rtd, 0);
 
 	rate->min = rate->max = 48000;
 	channels->min = channels->max = 2;
 
+	/* Packed samples only exist in the frontend, the codec captures S16_LE */
+	if (params_format(params) == SNDRV_PCM_FORMAT_S24_3LE) {
+		snd_mask_none(fmt);
+		if (cpu_dai->driver->playback.channels_min)
+			snd_mask_set_format(fmt, SNDRV_PCM_FORMAT_S24_LE);
+		else
+			snd_mask_set_format(fmt, SNDRV_PCM_FORMAT_S16_LE);
+	}
+
 	return 0;
 }
 

-- 
2.47.3

