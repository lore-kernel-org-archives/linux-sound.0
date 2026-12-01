Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796129296;
	b=Gk5SWGjMYaV+o8Tg5U95g87LUD6PsEfO1pIwFnB9xa4dDeVdDXYVgSrOkQPLr7ZlKIsB
	 DKuu7b0fH7XGQ4OPsA20fujHHMQS7BG3VQa8sMQccsLut/3jWZX9fwG949GcT/JI3Pkwm
	 yWiuHmeIRY/ncjhQ8NXGMc5likj49QjKHZ0MsrjpffTbMlnbiWYXlvjkmVXFA7YDLAaql
	 FRGjW9lFvt9/LdVaVWAUYJzFV0mF45sJ9JGjn8CqWQYZ+0mZcqkxVAt1Oosm74G3IvGYf
	 I9CFC2uXbJvDqQxPa+K1sdmvo1uLgKfDicGdVYJZhRTTHSHD1Yela5vcAY3iKk8LbkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796129296;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=sdHfAwVsSM3RcFXjJBfo1djxmQ4t9JJY0AduxKTzTBY=;
	b=wISlGCurRBTJ2004hIYWfXWRlJotGVQYv5++0YWyRD137OFRvxtVovucxtrwFCK2Yznw
	 CgzdDTj5JWOpkdbDg3p+6oHRM+XhbUGyUf+QUjN76HlpBClxT3bSomibG4Y9uAD+f93b/
	 F9GaoWlwIgudx+F+GN48mnuYjHjJH5k8NWKP2Ti7FhREvYvItc+d1lJgMSUjjzGtDsBWu
	 z5S2o+kxXXD3SGM/Z2th57SfjQFjXmKF1dMPDCjhzI/N3+K90xV7wfqddgLr5RGDdAeqs
	 HDyg6zksR5eHjcww9u0zbDPqPjRoKSObFWb7vGvz3wcJxRv+G63SpWqK/01fDAx0AnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="K//I/jmt";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="E/Vno0aB";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51CC560A2609
	for <linux-sound@vger.kernel.org>; Tue,  1 Dec 2026 12:48:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51CC560A2609
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=K//I/jmt;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=E/Vno0aB
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1AQ9DH455600
	for <linux-sound@vger.kernel.org>; Tue, 1 Dec 2026 12:48:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=sdHfAwVsSM3
	RcFXjJBfo1djxmQ4t9JJY0AduxKTzTBY=; b=K//I/jmt3jMYAw18dARgdB/xaXB
	Nxc1Q1Gq9AyM1yFaIQS9lZH4HRKuqTP22iDI/ORiMTxN+forwlubGv3nwQAtsJc/
	DxC/AiGoUyERJJsAVjYrIM46E9CRLrJ19InAzATPWl/1lJlH8UviB1+r+0b+pcKc
	4FQJfkTbuu3m6sqDMSBEd/+OwxAnwfTWZVbH6yJwXMr/plpGA2s52XwqKmSg7FwA
	vBcDa3pf7F8Ju10fBaSvWSgnH+UzLbLIrqrII3kGC5Vt3ag6AhhTzk9e1V/g2MKb
	hEmXMp9LIjKkni7XVmNWgHAuLA5NmvKT8PrXe+9J5PPlDbkQ0IUEiT6zgMg==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9qth1unr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Tue, 01 Dec 2026 12:48:14 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94967c6d4f4so1329556885a.2
        for <linux-sound@vger.kernel.org>; Tue, 01 Dec 2026 04:48:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796129294; x=1796734094; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sdHfAwVsSM3RcFXjJBfo1djxmQ4t9JJY0AduxKTzTBY=;
        b=E/Vno0aB3UDgQIABpaeMbcFCEJ9wHfbOzPYOgDtfmwSkRFHaobikBZfS7seGun8Ylc
         dU7nKWjp0iqybRISX1SMq8sDtugG1f9qQrkRavKI4/FLz4XyxZWsBHU1ZfWoYMhZ9EPA
         a1n229q0AAxdnKsCg1XDx8K99g9ZR30+NbyezmlYc0DwN0f6Y242Xd+Q/Vvx2Mp0I1Dt
         WC3/uteLM493cv1YGAOE525+WvdN9+vsW1xzNucBy6isiLjHNrgxoueyhj1Qm7JwcaUr
         Ag0UsafaxSSVxAGcWM+QOgMstG7CDz+sf6UgKJb4BGRfPHUqn7odxuPA8YzUFUJKvLTE
         G1lA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796129294; x=1796734094;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sdHfAwVsSM3RcFXjJBfo1djxmQ4t9JJY0AduxKTzTBY=;
        b=DT1xDnYJ1k6RKr9uZlcz68SmuDnEbCj1pOUk3M3VlYfOxNzSmhY3R14Je01mUjBAx2
         ows/aZLUYQbZb/emaLeNYWp8lZps+rkx76jkVsRYUzs2mkCxyoT23Zk4IZaZELKOOWT5
         PcO+AUQLSBXKq3HyIBrkrEKTfwQ8QoJFiu31lsVDIOGhSHokwwPjvLuiAPfkRIphMldC
         0TwbrY+xiVtbXVaSDENYO2+wcX52pWkvBcFaIMiJjn0fk+e1W369R9PuZRwY2Fu9nx9U
         mkZJ30Si7vKT1+AWErqBwPTXrATA4vfhR3UFZ4mzlcRLkqxJFS7p1VftyaelCMrXUADf
         SbWQ==
X-Forwarded-Encrypted: i=1; AL+hErGlnno+v5nu9dj7Ls32Bs5b7bKdoT/z/yDtZODIckw9Ca5VfFRGD9atHzccEMvcBzGbLIIW7dr3tWpXPg==@vger.kernel.org
X-Gm-Message-State: APuU4Z/qpmflHk7984fA+IYH785NI2zPCXPPl9gmuZICejmUwSWc5u1Z
	4kp0f33lCihhTzTjFUbTFRYYrZgCNA2ubfneUT26Zyq/uYqCIcfgJpyIyRsrtnCN+EJTPW30F97
	7vefkOEUk0JB9yeA/oHYryKmJ+3nWctfzw2MzBCAN4actpHQOkhX7GuyRI+EUaP5jVlV/sn8l/w
	==
X-Gm-Gg: AZFdTZf59UMA+2h/eimqfS8O41VsUyiaHBg6aIY+CMLjzDwwNZVB0a72X4WqSXRid+L
	OXUYu/wdW74n1V9ZH+SC8iIU+zmTqYgeKsHQkVW7nZmrlfw04ngWHt4ZfZoM1uv7BIorPBa4tgV
	ds8rwvD0kGgSNJ9Elan3LH+czYO7jrXsblKvG3MMazSd7LyiOZNr7gfpY6uyndIErJOUpj4VYTT
	xKkE7dbd2jfbH19+4WmlBe+/wO8DzrBZqx7WifdzLq0ELMRBtB6c4zvgFIA0gmub85wIqL66CGJ
	XvcQkUXYKiOze4eQsgKVlvhnuiKr6p1x0+cTMu+vv6e5C594L2Ds/A8CuGONvV4ljf9JnDPg6Bb
	JIFCgvjOu2n7SYujxDzUnAUGPn/2lRhgF+OtFBBCwxSYtnPc3Gk7amxG/HC5ue9FR
X-Received: by 2002:a05:620a:40cd:b0:949:5c62:e775 with SMTP id af79cd13be357-949ba9b991fmr7129439185a.15.1796129293604;
        Tue, 01 Dec 2026 04:48:13 -0800 (PST)
X-Received: by 2002:a05:620a:40cd:b0:949:5c62:e775 with SMTP id af79cd13be357-949ba9b991fmr7129432285a.15.1796129293097;
        Tue, 01 Dec 2026 04:48:13 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853a9687sm1131892375e9.10.2026.12.01.04.48.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 04:48:12 -0800 (PST)
From: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
To: Mark Brown <broonie@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>,
        Takashi Iwai <tiwai@suse.com>,
        Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
        Randy Dunlap <rdunlap@infradead.org>,
        Shuah Khan <skhan@linuxfoundation.org>, linux-sound@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        alsa-devel@alsa-project.org, linux-doc@vger.kernel.org,
        linux-kernel@vger.kernel.org, Ravi Hothi <ravi.hothi@oss.qualcomm.com>,
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Subject: [PATCH v4 05/24] ASoC: dt-bindings: qcom,wsa8840: allow one sound DAI cell
Date: Tue,  1 Dec 2026 12:47:34 +0000
Message-ID: <20261201124753.196748-6-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261201124753.196748-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261201124753.196748-1-srinivas.kandagatla@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: OBXmk9u7vTXn1NBKu-jragLRlRWpbWAM
X-Proofpoint-GUID: OBXmk9u7vTXn1NBKu-jragLRlRWpbWAM
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1MCBTYWx0ZWRfX6N99+YGZS+Um
 CSQc3hj/UT6jSBjsRdUOny1fGVWAtFwK1JCnEaRtII0dWbRsfZcRQhAChpEUzP0XbvLM6nYgdb2
 TqoXjZ2KZOBzE2uLwhIY2tQAXvRt264=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1MCBTYWx0ZWRfXwTeM2afgvPTT
 RXr9EsSVPTJZtDHFux9Vf+Hip00FMo1tskdT2CI2d0c8ecXdxBuFfetqpn0wj+SYl1hISJLxf2N
 sZGLSosKsTjpFSSV2Pu8OTXCyfY8/12PK6dpRuU/s0kehhaTDhls7fh/r3DX942kvlOGnnZeMDs
 eu8dO/+vjnT11FCyTkRXWTjYHuSbHZXxLUD8lKyAN4oaf4i4xHii3WOErz7/YH1draD0q/5DuZb
 HsxW9M0Pmk9TQdIJ6YVuOG73oCfxCAnsZs0B928dnj2INubXcOiqd/Rt8yIRISYOFfZGatrtCGz
 WLnELMQY527gY6GmCJKzKYyuwxd9u80bBcE6IntqVe0mL2ekIHj6p4+q3srTHZaHu3+ozB6NMQ2
 DQ7dS5F30ljfsb8A8WCSrMtf7FtF7lO6welAcdW7oTNYSblFEXBjlOsbwDq7bOdQ683TTDnPho4
 xmD4QS/AyKTMSUnXb8A==
X-Authority-Analysis: v=2.4 cv=MLn1C8Zl c=1 sm=1 tr=0 ts=6b0ec20e cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=kSI3p4Jxhxt2vPjtXf4A:9 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 bulkscore=0 suspectscore=0 clxscore=1015 malwarescore=0
 impostorscore=0 spamscore=0 lowpriorityscore=0 priorityscore=1501
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010050

From: Ravi Hothi <ravi.hothi@oss.qualcomm.com>

The codec now has a VI sense capture DAI next to the playback DAI, so
boards which wire up speaker protection need to address them separately.
Allow '#sound-dai-cells' to be 1 for those, keeping 0 valid for the
boards which only use playback.

Signed-off-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/sound/qcom,wsa8840.yaml | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/sound/qcom,wsa8840.yaml b/Documentation/devicetree/bindings/sound/qcom,wsa8840.yaml
index 866c5e780fb0..42ae6d60a874 100644
--- a/Documentation/devicetree/bindings/sound/qcom,wsa8840.yaml
+++ b/Documentation/devicetree/bindings/sound/qcom,wsa8840.yaml
@@ -41,7 +41,10 @@ properties:
     maxItems: 6
 
   '#sound-dai-cells':
-    const: 0
+    enum: [0, 1]
+    description:
+      Must be 1 on boards which use the VI sense capture DAI, so that the
+      playback and capture DAIs can be addressed separately.
 
   vdd-1p8-supply: true
   vdd-io-supply: true
-- 
2.53.0

