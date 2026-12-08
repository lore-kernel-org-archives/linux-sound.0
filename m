Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796737559;
	b=fhttPYXLDaljU9cZ66MkPk/aOpxejtEsH/915FVEPws6Wyd/jP8rORyiw93wyYUimbOP
	 OSPe/x+ZlzIAAKaqGq1o4JHIHPaxIpr931tyuorHThrLyYtdHWf5EGXK6f5i9GBeVX4rb
	 jTWGvA/gDqfXvssqtFtzBwwrjdfpQLMuZHAcAO7+ClGNWWS3XMt3v/grL2AhWU6uY+ANG
	 o80ZJauuQwpOwStUxrd7e9hzGLwnJNfaQYQceqXCyBGGxxy/FF0rn7aXL6KFRN0j+Sksr
	 f1U1l57nnfEdSda8Xnu8lbkv+4E83T2pkZZB+0XMp68QJqJkIvy17OOOHy9HmM6pfiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796737559;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=bIOE68+ZjGnuXEUIswEJ/FAmyk++OeavXjAjceaXBfY=;
	b=F5xt1YONUDykHbPo4WdSu6mriPe5mTZ7aIxb2IQ1x2cliuX8YhQQ/I0hRf3yOVF3hc5F
	 58wDE7laxwClUSCBFRAWattP1x8tpDxy3fou3jMUGw218SB49u8Xl78X+grM+6LfyZ+t9
	 ov1wCyNHxjmesVtYeAQQfDCEfUSMSQeWFwd+OdapQeXKA8fHTj3eO2Dg5u4Xy2lRzwLcx
	 +LLJ3RaNft8JUGf82eoc3KlyskftT2yDySxDD8ywIp56xi4oxvnfOvq/70B7qrjlZgLut
	 /yi3YhYlDt2cKwm7aaqji8jG/xe072fdv/xqy36Tn5wWaXOBXZP04AMaD6f81o9sO0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HSjaR6lw;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ST+HpE2g;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95CD0606A682
	for <linux-sound@vger.kernel.org>; Tue,  8 Dec 2026 13:45:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95CD0606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HSjaR6lw;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ST+HpE2g
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8DB2O43178592
	for <linux-sound@vger.kernel.org>; Tue, 8 Dec 2026 13:45:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=bIOE68+ZjGn
	uXEUIswEJ/FAmyk++OeavXjAjceaXBfY=; b=HSjaR6lwYp+1DGDmMQo7ug4IPEf
	5vajTpGHntvRfOn6Ao7bvxvT7+M0SKUHnccgF/DzR5obLUKvn0mSne/MGa6DctGi
	XF3pgvirIoMpcSUp525qIISmNXCloX7z3/vxOBWAgcnYrYImj2JAqPGD0wxmuhSD
	T1MjhN2/13witHYMhDsW/QIz2XRxVRXGxTUUImLzjpa14Gsb537q7uLj66qptcwq
	GC5OEPFIAIqC0JEFoIOiSZDaOJd3TfZ/v0zw3cky6Kp+8uOLwLs6uOvLT+19IbaV
	EZtpu7V2+YO5V2ffhjdZR1YdF1oMTRDcY6pnLv8BMGRgrKAl3ZX2kC7NCpA==
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com [209.85.219.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jedv6978e-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Tue, 08 Dec 2026 13:45:57 +0000 (GMT)
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-923b3f67766so13048616d6.0
        for <linux-sound@vger.kernel.org>; Tue, 08 Dec 2026 05:45:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796737557; x=1797342357; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bIOE68+ZjGnuXEUIswEJ/FAmyk++OeavXjAjceaXBfY=;
        b=ST+HpE2gQhyX5IZZyDd73PUpKuqeZyBWA7kSxieG4tN13cNZ0ERMPmN2LSYA0kwBx8
         XScMvj5axo4LthPU1yNtVH0gpMHj8neAvDYxhTB/VP6+GopoZTiakVaE8FIZe0TalAjI
         vUq/IBNg8Q72EJOqt5CzTchoX3Z3XuqD93a1yeghtS2OJB9hiJqK5lSmD9vyYky5c/82
         5tsapJR58IwYinuuHWv4KggDUYs1D8Y4iFQzgZFIlyRQ3YvrR70VV2CSUAh0fO4+b3Xw
         i/96W767T72BcRfAz0uZvuIqvKhWJBkXZloVEeL2LIqctQMwmKl8MCqC+vipuQJx5o7e
         PDrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796737557; x=1797342357;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bIOE68+ZjGnuXEUIswEJ/FAmyk++OeavXjAjceaXBfY=;
        b=uf/eweySezr4xh+8axz5Rgc1d8/4SvO3mZM99Kg0Q1kjtaZ7lyV+U3tR+wgO0fokcH
         DNbE5r1w8nyvKXub7KndWxaW5r9E3nutq1lRVFh+a2zp802hOyG3AfM2oldX4JOxYG20
         ZSEj1iMPjPvrlsEp8hBPuZIoReBVBS3vLTd6kGfcg2nk7PUc4zLo/yOdVxTUtFAb/GBL
         tuSSFhDYoCTfIVTDud1iL5kWv0HFVkHF05sT4JMOD4B8nG6alDQMa3pfeufeEkSZte7b
         Xe1uKtOi5hs2Vzw6LWHJjqYMi7pe1Le9S0h8ZTQOeawvH+emWiyytyt+Kxl65Vogouvx
         2rhw==
X-Forwarded-Encrypted: i=1; AL+hErGMxHc05Y7hrARBRLRZK0z2MHslPhDneU1Gxzv/2Vx+SSnDVSxQtDJlU+zSvAU0VVTp/fcwrsJ/8J8YKQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z/ShVqzNn5Jg/5KZSiYbGDFDofNXSxcODB725/AxVO7VSJgpFsV
	+e5/ZRk7brdrVtTYjNLs6ooYuynp3O4YI3VV1OmzBje6mEseVZJq/v5KTPoZ7nPGo1QKKeuGJgS
	gnccWlMhAfqbpC5Rddr68r7VpIjGcM6fEjtLbinFhP15qUaoLKTeSJKqExHjJtmTL8Q==
X-Gm-Gg: AZFdTZfKzEWKQWLwIe3BxIt5tUI92HwqwgBGVChIK/yQiGrlKqbfEhIcnop4zoBW9+g
	9zgipq29dfMpBaItCOwlv1s45MPmugsMFR9Fqrs1PA34EOlPeAyVgOVEC4W1EbSa+oGkHCB+tQM
	taqEyxakrDZZcXklkqwyCsWpJIjLvvlGA6tLQsEYru+WeXYB/mLpTBBsknIIQXDqudpD9eJwIHk
	xBPYNf5QQCtDAFrAgFXOkwMa3aX5Oj+IxRCqEvEhCQlZDMLHUXQNu4l9XkCroSIaWxSRx0KlAYx
	pkzDlre0kEmL7Y0h4CTOtM/OWgYSRzBuX6x9kTvhqSkPdgD73J7OHn2M0bOB4c55E0X/sdr3WGc
	+UMmnI2vpx76605J7tB6GaJqadst7Xxe9INUhLrrC5T37mb6gWVczYd14a6QFsINw
X-Received: by 2002:a05:620a:404a:b0:94a:42a8:da01 with SMTP id af79cd13be357-94a827939b4mr2135202385a.24.1796737556676;
        Tue, 08 Dec 2026 05:45:56 -0800 (PST)
X-Received: by 2002:a05:620a:404a:b0:94a:42a8:da01 with SMTP id af79cd13be357-94a827939b4mr2135197285a.24.1796737556094;
        Tue, 08 Dec 2026 05:45:56 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06bff5cesm75134285e9.14.2026.12.08.05.45.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 05:45:55 -0800 (PST)
From: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
To: Mark Brown <broonie@kernel.org>,
        Charles Keepax <ckeepax@opensource.cirrus.com>,
        Vinod Koul <vkoul@kernel.org>
Cc: Bard Liao <yung-chuan.liao@linux.intel.com>,
        Jaroslav Kysela <perex@perex.cz>, Liam Girdwood <lgirdwood@gmail.com>,
        Maciej Strozek <mstrozek@opensource.cirrus.com>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
        Sanyog Kale <sanyog.r.kale@intel.com>, Takashi Iwai <tiwai@suse.com>,
        patches@opensource.cirrus.com, linux-sound@vger.kernel.org,
        alsa-devel@alsa-project.org, linux-kernel@vger.kernel.org,
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Subject: [PATCH v2 2/2] ASoC: SDCA: class_function: mark PDM data-port terminals
Date: Tue,  8 Dec 2026 13:45:43 +0000
Message-ID: <20261208134543.76920-3-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208134543.76920-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261208134543.76920-1-srinivas.kandagatla@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: PycnWCNzT7EZiocNr0w73eZjXZ-h8SKA
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA0NyBTYWx0ZWRfX6pg7uiGAKNXb
 9xTAPKs9UTT+khir4JnYSwAjVpxP7eYvWcXVEIDxXYCNQ+QKOlS5dfOWzoUxQzDGptSlUsPCtUH
 d2m+3uOMKC6OkukkTjleRbLxCSAEXsk=
X-Authority-Analysis: v=2.4 cv=afP0Dhot c=1 sm=1 tr=0 ts=6b180a15 cx=c_pps
 a=oc9J++0uMp73DTRD5QyR2A==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=w1d2syhTAAAA:8
 a=EUspDBNiAAAA:8 a=0o_WhHQcJ6e7tPDH-2wA:9 a=iYH6xdkBrDN1Jqds4HTS:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA0NyBTYWx0ZWRfX29O6tgHLR3YC
 JI9OOALiVbENG05w8rrCEfURGOiG7VhLOTPqsADQo7X50CFVunextFARi+XBJZCsYVS2FP5ad2z
 F0H1nNmGI6SFwC4p0yYmYZVRrh1JUW6cMbKTFhQDwKvq10+p17FFfAHoj4Yf5vqECOkBcgfCIjI
 5yqO1hXnuTPYaSDLdYTT5DQTViWrY5xxLup+bTX41y38LXyL/YbFmK7I/tWNkj3lRoA3W3FG8CM
 W+PuhEyJ57WbFpLsIS+bHAL3dWoKyeUwR+1QHrTm7Wrp1sLQlYnEikhe6whETPd3BD1VnYqBrj3
 X7abX1Q0YYdD/qhqGQlFz4qKu2MojekErzeuMAGpIJZwcBw+JSXx+G+YxTMvY8Rp5sVjrr9KBS/
 QDnvMjJM8cG6mtsQfxMYDsEmlaEYqF7wQj+a5GOE1z4oxibbyctEMax0LpSdUVlzYwtLovG9j7+
 HPV8t14Ni8cfXzflqGA==
X-Proofpoint-GUID: PycnWCNzT7EZiocNr0w73eZjXZ-h8SKA
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-08_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 suspectscore=0 adultscore=0
 lowpriorityscore=0 impostorscore=0 spamscore=0 clxscore=1015 bulkscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612080047

snd_sdw_params_to_config() leaves sconfig.type at SDW_STREAM_PCM,
which is wrong when the DAI is routed to a PDM data-port terminal.

Set sconfig.type to SDW_STREAM_PDM for PDM terminals so the SoundWire
core sees the right type and does not enforce bps match against the
PCM-container-width value stamped by the helper.

Reviewed-by: Charles Keepax <ckeepax@opensource.cirrus.com>
Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
---
 sound/soc/sdca/sdca_class_function.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/sound/soc/sdca/sdca_class_function.c b/sound/soc/sdca/sdca_class_function.c
index 1f0b5954a948..2483ecca7469 100644
--- a/sound/soc/sdca/sdca_class_function.c
+++ b/sound/soc/sdca/sdca_class_function.c
@@ -143,6 +143,9 @@ static int class_function_sdw_add_peripheral(struct snd_pcm_substream *substream
 
 	snd_sdw_params_to_config(substream, params, &sconfig, &pconfig);
 
+	if (sdca_asoc_dai_is_pdm(drv->function, dai))
+		sconfig.type = SDW_STREAM_PDM;
+
 	/*
 	 * FIXME: As also noted in sdca_asoc_get_port(), currently only
 	 * a single unshared port is supported for each DAI.
-- 
2.53.0

