Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796074273;
	b=2RE1vdQJTg+ZGC/88CUA/7m9t7HDbkqcG7xVePfe9uMRhACavwW53Tk1lycUX/joj0KZ
	 1qtNt4toqcarc44TMrz3nrPQUVf87XSJ4AbwkCtsXQkJemhzt8zwld5PH6ECHIWJm8Z6+
	 GHSgGmgO7Dl/A+zBBt1ADlrSoLMNF2dEBSDQ3s2j0ebmivHmKcBcsuRt09xuZRVpaG6gY
	 RFPtkOlovKFCnm2tKC/y7w1epH6UMG5K6FlbjpUYMjkV83ctQxxlhiGUxxnd9OE7/sbUL
	 6PRGho8HFjJx7+4B4Qfouz8jhb64a1F6zOHBU3cR26BsNhNX9i+QQZBI754CqXIRiJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796074273;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=2NMfiLBWHBraD6d5t03iOIotkczUU94EzQsw9iHhouU=;
	b=qg0qmKh6X9sqVaKUn8xNTrK1OavTHKAXodpvqWxPVJqbqwfMJw61Pt9Vc/SzGdJDRdz+
	 /F/ivJCM6nkFM1STwnSr/Xt6ra6nQ59mlfVFgQNLeZSdtRjuRHl8dFtYtYjPAeDUYIlo8
	 DtFvFSp7Uh/vleaKyXTI+tdVuiAAg1TRUZfRa8c7h+makNcqg5zqjdHJV3BqYvxtGP5o0
	 vsm3P2H0sjOxscE2Tb+vjPw/cPLhRviODMndXpam1eeHVgZ6n1Pd0hYRsgnO9Juqk6Wh7
	 2RV/d3TPSPipwKGX7dPHxByvj3w1paujduB5rwZFdf1qWH/IgWk7S9PqzLEEva25NnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nInNiKMT;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VkIhyMAD;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6DED606A320
	for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 21:31:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6DED606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nInNiKMT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VkIhyMAD
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUKwo123812396
	for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 21:31:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	2NMfiLBWHBraD6d5t03iOIotkczUU94EzQsw9iHhouU=; b=nInNiKMTckKxQUQV
	0c5CRzZLloITetTHDoOTnMc0R19PCp9SqA0N7DCJ9/nzxG1uL9vbMCKcA8vtbWEt
	XW/ZuZbq1KmUahXwqfT2Wn2LiR3EaVjpkSE59/f+yQsZy9/GVfwSfpkDa7J/wYiy
	hlRtNdnt6cG1kvR4vo1MtYSKrPrbg1/OvJ2RyMwNCv8HJrubq6z40olFSnbV1S4I
	JcvM41umbOMXiz6QotXsTScG2FCecvobRkHXhpJifVtAnt/CeYMgmC6ED0V9XHPv
	UjoFakznlHNhOop/WxbhWqqePQhNajc9kQX1T2TgZLmGrKOZcn8IkuBaJ0Us31e5
	u6uJ6A==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9gnbg3dv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 21:31:12 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-341eff9e381so15985804eec.1
        for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 13:31:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796074272; x=1796679072; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2NMfiLBWHBraD6d5t03iOIotkczUU94EzQsw9iHhouU=;
        b=VkIhyMADkEl5YCCAOJGTvYhb/yWOlZ3DBBVziQ+T+11oB/yl8BAYpw8ihhHdVnk4wv
         TXNKaqOw6fjZbV3zYnEe4kvU4GiUV/0zjmEKwffhcXXFt6bE08BBV+EYFd1yfiTGf4GE
         G1oFm25uokari0jKe6WeTlZrttr3kye8oSPOUBgwk8ja/Al//iHz785gZzB+AOr0sIf9
         W11ej4/Fn/b65/08lyWXG9EmHnAfT9Ixc9BUKuXvQryTMUKxEpS4RvQywewLUSbx0Qqq
         sAzLJ6QUmaDB0gkNdiS+y/6R21Gz2KlL6aM1lMMzv/NqW29PQJWDcb3fRtCwj4mPU8F7
         T3+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796074272; x=1796679072;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2NMfiLBWHBraD6d5t03iOIotkczUU94EzQsw9iHhouU=;
        b=0EmyHudHjF2CWSIK6zbtXjc+7Ob6lcIUOeFdKXa/vfq7dhBEZ05IWtHHiUExKYlRGC
         swnkYEtiWt22401z3GR6c2ONo4AqNL7LKSPGtL7cthigTSe4ZCaJG1v0XrefQqU+goEZ
         uviXvrl+xl2hcHTL+SRW0e9nhaelfUmOztL0V3vVUZi5kqHT7jaXw4T2q5v9WE2zRHl4
         qYRbMXTlMkP9tLcvKl2Qz97DYVYzaZamYF9jETefbeQbZTeQ6fcG2mNGTOuIT0ayuWnV
         tRrDRwpvqOUWl5lQseSHHsxqO2ALgukTB9GQ6dLl98dp6pNAEcQp8OpcQj18atESDnmo
         R1BQ==
X-Forwarded-Encrypted: i=1; AL+hErEeuyLv0qHBimE0hGXm75JP9zA1j79sUgYMwSpy6jUrKPCc4U6mIiMNT7Y2HSXrL9TZ18e8wiK+t/RpJw==@vger.kernel.org
X-Gm-Message-State: APuU4Z9FNbJbgLl6pdLRGxAblLk9XdIP+uYo1aiWqXyLky+AoZzVmOHT
	/JtINokEpL/6nL7NSnBHZ/+f4PwrQiaIW2fyKlFg/fW2lO1xD1aId6/X0cy02yfxd22kBYsBull
	S3JS0Z4lu5VcO9c6a1alWI13ZjLtQdiECXqgN2ZT0ToOUjdTSpZ4NuEVIPh3tj2dt1bAnlAlhLw
	==
X-Gm-Gg: AZFdTZfxIMpUXnh0t4MIv1gI8purYt4a+wZhumtswYGgFF3pR/ZEVuUuGyTH5sbnOMd
	IyulCT1SZ+HX76Ji3QP8YQFUOclQXKQcXm9qjZyNiVtxIXDXMh0+n4guClRTdT80b0UHlcLrxxe
	M/2o8bNvk05gW7i7npC7Dbp2ubaI5rLgu8eHNtAWBY1TA6JOlrrWuLKu2sT/hJzY3vOpJHb5xZQ
	cpfZ/rsJBYwUgKFcaW8vlGtrErduerUw24YhoD7qEgVTBsTv3egT+ieLNrTwKgNz8Pi+2dlWDUe
	e2uyFr+gZ/VyD0IMOTUaGYMD0jjFTqv8cnT44SKWoXZFZE06u0k7RGoJyJ+Nvkuke8yD1gnhKBe
	Qr826mWWldf8Ae9B/TzIEiEpR3wJ6KD2rog2Y4fYFAsvJb8AtgcnfoArmfyrxcI3cJH+dgfWy15
	rGSk+bOMkv
X-Received: by 2002:a05:7301:d587:b0:381:d92e:ecab with SMTP id 5a478bee46e88-3856f25884emr31511776eec.11.1796074271478;
        Mon, 30 Nov 2026 13:31:11 -0800 (PST)
X-Received: by 2002:a05:7301:d587:b0:381:d92e:ecab with SMTP id 5a478bee46e88-3856f25884emr31511744eec.11.1796074270773;
        Mon, 30 Nov 2026 13:31:10 -0800 (PST)
Received: from hu-mohs-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm128672289eec.11.2026.11.30.13.31.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 13:31:10 -0800 (PST)
From: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 03:00:34 +0530
Subject: [PATCH v4 1/5] ASoC: dt-bindings: qcom,sm8250: add Shikra sound
 card compatibles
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
Message-Id: <20261201-shikra-machine-v4-1-5c7261806dae@oss.qualcomm.com>
References: <20261201-shikra-machine-v4-0-5c7261806dae@oss.qualcomm.com>
In-Reply-To: <20261201-shikra-machine-v4-0-5c7261806dae@oss.qualcomm.com>
To: Srinivas Kandagatla <srini@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Jaroslav Kysela <perex@perex.cz>,
        Takashi Iwai <tiwai@suse.com>
Cc: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>,
        linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        Prasad Kumpatla <prasad.kumpatla@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796074259; l=1514;
 i=mohammad.rafi.shaik@oss.qualcomm.com; s=20260424;
 h=from:subject:message-id; bh=KSrSXEahZQMd224943c8LnPie0khXp4nfj+R+BunIW0=;
 b=nGR6D0byZmRk4NCv88bvVhg4vkZmj9LfddK1yo8u/J293OoSyxw7NJlpqxXGZ8fDeHmUJKbgb
 6O6ihM632wXC93J0lcx0rTDzO7jurxIFNzIRWrM/7sLw5BScdBoCqxq
X-Developer-Key: i=mohammad.rafi.shaik@oss.qualcomm.com; a=ed25519;
 pk=KZedmYgMGYOzuTpLGv56tdrL+pTLDP8pdmfQ91xemiA=
X-Authority-Analysis: v=2.4 cv=Y9BtIReN c=1 sm=1 tr=0 ts=6b0deb20 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=IO9S6bmGf6N6HOI-BKEA:9 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA4NiBTYWx0ZWRfX2JlH0Sb1Mwkw
 A9BRZB/5HrAzja8gcLcDBjHFLDxsuL4caakMsgqb+eyxXcyyHOjFtHwx9xFDbVC12h+143/5pVI
 N4cMO48T/D836siNwJCl74XrN6gxX6w=
X-Proofpoint-GUID: tWsJQURI1GdpZd25ImzAccPzjQ5Do5g1
X-Proofpoint-ORIG-GUID: tWsJQURI1GdpZd25ImzAccPzjQ5Do5g1
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA4NiBTYWx0ZWRfX/WMxpL0DmmQF
 A5jfVKx7IoDADezXkzGmczj0KKw3WvvuAlIjqLRRx1lK503gsN3msQ3iUXJsGUouHViCT0Z8VhU
 mne8qqGAKjesES9HpP/yAzQYpGO2RIHCSWE1Ll2/Gv+xS8N+qpiPuxm+kNTY3BSFEplfqs7i0q4
 5V1RdyUwnPHTMZG2XdcNBflfKFc7ofMWINNiO1G2TlHG8+IYOrjtJxhPvj6/FlpffMtdKUGPYeO
 CfO1gPBN+WhbmEoVSpdB72+A3TTWWl3PuIfT/Iv0ukeo/LKAXafcjJYx8h/igg+Al1iUJtKa9ha
 X9TGzl6cUhGuuvXuj2KYErzYTPapSGnWhCyITcvtBQ92H7+h3EKXwNKwFoaGzWixysIR5kRi6b+
 SNl3Er3hUApjH8ZHSCUfz18Ru1WKr3X9lhjWoZvcY8BKj0g5Bae6UE5qp/KvKd4PbY1k0FGlfO5
 Qu7IqS/hMNpIdQwHOGQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 phishscore=0 adultscore=0 malwarescore=0
 clxscore=1015 lowpriorityscore=0 priorityscore=1501 impostorscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300086

From: Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>

Add Shikra sound-card compatible strings to the Qualcomm sound card
binding so DT can describe board-specific audio topologies:

- qcom,shikra-cqm-sndcard
- qcom,shikra-cqs-sndcard
- qcom,shikra-iqs-sndcard

Shikra EVK variants use different codec/interface combinations and DSP
processing paths. Describing these variants explicitly in DT allows the
machine driver to select the correct DAPM routes, controls, and clocking
behavior for each board.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Reviewed-by: Prasad Kumpatla<prasad.kumpatla@oss.qualcomm.com>
Signed-off-by: Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>
Signed-off-by: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/sound/qcom,sm8250.yaml | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/Documentation/devicetree/bindings/sound/qcom,sm8250.yaml b/Documentation/devicetree/bindings/sound/qcom,sm8250.yaml
index a890fa288a76..1dc164e2c73c 100644
--- a/Documentation/devicetree/bindings/sound/qcom,sm8250.yaml
+++ b/Documentation/devicetree/bindings/sound/qcom,sm8250.yaml
@@ -57,6 +57,9 @@ properties:
           - qcom,sc8280xp-sndcard
           - qcom,sdm660-sndcard
           - qcom,sdm845-sndcard
+          - qcom,shikra-cqm-sndcard
+          - qcom,shikra-cqs-sndcard
+          - qcom,shikra-iqs-sndcard
           - qcom,sm8250-sndcard
           - qcom,sm8450-sndcard
           - qcom,x1e80100-sndcard

-- 
2.34.1

