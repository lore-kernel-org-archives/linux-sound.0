Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796073800;
	b=KY4t9mZUTczTakGj6t7fkeOxm+mAAwgYkeghkplSm/OtDcJKNxE5vg2H/nsEhXlX34iK
	 88anZ0nxoLa5XJ5NvCRGqdg5GGFKAkYkQ0XHFh0DHM61IUZBZZkpzNCvIGLo3jffBWdDy
	 wFB5TQV1+rpRlAS0Vpqg5Bx/eUVC9KNCrwxjQrrhz9FF76o9mkHz0aG5vK8/OFRLHNkA4
	 deGVidORY5BrFjbF+dnSyhDfgtaChmZFMEUwGCC51mKtSwomSHZj4tswByTvE4VuknYYB
	 yiSYHPqS7p3MO21BZIBY0AsCbHt6jIrRV2FvVig/iOhKh8wP2FHv+jPoU4vBYdGleuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796073800;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=sdHfAwVsSM3RcFXjJBfo1djxmQ4t9JJY0AduxKTzTBY=;
	b=vbVGw4bpOQY/1plTe0b78BjdsFQUWZ/2PYZKMEwUMgBPqLajYpI1oGhRJcbiA6r3fyc/
	 jS/NC01FmTvg9ncowpWnWhQo+x6yL/KSrOaDwIUB6VcoUh/K6lj7y+x/KPhNr5XAIUMmI
	 A2JGdjWbbuGMXKMNyQitAnh2HBKkEBpOx6MCpKfuyE45AzZNZnrh1xs2f7qCHGffh9vEJ
	 9YXjw7B2l5cJYPVFjix8bsAU6Wypyb+vvsKj8IV4a7oSF0Aiux/7JhKoCVDYLFOBnpwVE
	 ex4VzhrM7Wph3yC6xlNFCeknmKlnXzamX3F/cS6h/4Xc3qspYeEBofCduWXM4acA1Qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EZ5IcVPi;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TUvuA5OY;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 738DC606A33A
	for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 21:23:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 738DC606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EZ5IcVPi;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TUvuA5OY
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUKQuAM3187447
	for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 21:23:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=sdHfAwVsSM3
	RcFXjJBfo1djxmQ4t9JJY0AduxKTzTBY=; b=EZ5IcVPimevlvxqcwt6YwtGNH/k
	92kFHYmThNOc1+xZet1CQ0+ZOlMDOs1y6kGmqKX4SUzwesGDrBsRInmLPdP5pAx5
	q4sYhhbY4YD9Qv8uibATmPKcREh4n6xFT0/N58mOsP8kOI1Nc5f+xS2d4C67yNhd
	SVGc0bEQbY5FJ4WOm95eop5UTaLQuoSNnkSpz7CFYb7zxT+AUfK5ynrURCe1gX4J
	EgwlX2FYiFnPw5bhyPVtjZaOvCEvjkOEoVP11juLsLYKF4fuLuif952PX+ZPrsla
	w2Zi7+DM7FcLR8q3UeJKXhAoi0zrWFt2Zjyncf/zWKF2yjVgGcenvUVfarw==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j94wfu9tg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 21:23:19 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55daa76673aso138718931cf.3
        for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 13:23:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796073799; x=1796678599; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sdHfAwVsSM3RcFXjJBfo1djxmQ4t9JJY0AduxKTzTBY=;
        b=TUvuA5OYU3KEAo6nq4g5UoS66YzIsLXPWElEBFMSYyTQPK1BRDceSi0rstH0BS+Vc7
         ZKv1Mslt2qznPyEWdJxyadz1es0D5Vs5Xxj1L/ZS6JpNKJIoZGyFhg9NNagEbtRlY3zz
         +YvpHv+adqCczdPix62vxmjhMi4qc9nLGhoGs2nePFGeD1CV60YH8MuYiq0D1hqlPSDV
         NhEQquoVe0eLpyzCAxNYPtMor3A08ZON9u7cszlf4+V1nNsOZo/RrLxthYVhVB0EGCEH
         G0qdg/q/f5XNnhGbm5c4t1vyYDDyH1URgHVDQ4AvVYlIAKMST79Ajh5qYwHDgghXqxRR
         H8rw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796073799; x=1796678599;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sdHfAwVsSM3RcFXjJBfo1djxmQ4t9JJY0AduxKTzTBY=;
        b=w/eDmsqeiy0le1+iL9iuRShtUh8PAOsJg8W2f3HeyXeGA5USiNNhUYjcNsnLsgo3kD
         9AfnT+MYA4s/QniSG/aqIHVIhi4FJ3TPF1xlQ8rpad9N4MMiRCXNLSIGy0WnUieR2o/z
         wGi+Gnr9Hz7hCDY6HUaW4QChwGrTPCO4LQUJI0ZlAg+COrV9Q4QRYooH79j8lCZ25jyY
         XjN/r8jtmtNi6bHJL7VHgDeTAD4STxnYryYS93dSC61y/GDO5Ci7vib7AF207i04ehKR
         Hby0zp78PIREMa/Qo8VdnKgnfE7jyorhKTJh3AW+s9yDubHvy7bd2L0cCVWRKfLAcP8Q
         BNzQ==
X-Forwarded-Encrypted: i=1; AL+hErGPpJLGcLnnULqNKNfwadhFU9WrCRcttAd/CR4paKi6gqDUG+VfcYvAYFQiMMevZ1AE8GBD2HyJ182RXw==@vger.kernel.org
X-Gm-Message-State: APuU4Z9BmT3s3iZZvw/82mCiPufoKjPX4vbd7Z7Ks7eP8SHRYE9230kP
	Q9NN7y/7VsM9dPsA2U5Gly+9Wiij64ljJqYJc/aJ+AYqx13ZfsYrPT5ngUl3pjRJ7HmnFr/7cSC
	Qqd9bJMJkwygE0IQUPncCCJtcnJKE7cAP84jtYPvHvBKNkxggCPHYgFZBikRdwyZITw==
X-Gm-Gg: AZFdTZfe1oPG/3IeSnsuoxi7UwH4dURQaBimktXvxfcupd68uMbcyp+2wlGG1bwC6wX
	m4Yuw9fs2mNj6Lp2KpaXQjiuheWV+adp2Fm8xO0zp/mPx2eHemW6BlXfsuVgZpbnDakb0IB+LzG
	YPS8MWbvYBLEaT6dBqJ3+K3/aV61t8IdRaSTvXpcvjeEfsqk7ZWqoevDs0SH0ao3uyEXxqhsSfE
	1/qdJ8TOHwTi3UH7tYch2VV2hxIW+4kC8FFu8+72oNREOxQsY8jE4y3thC0X+YouQI9+lR6KfGg
	ApitO3bDEKyswDislY3zefEcbHrcDBXUXV7VzexSQq3KElTgUx1VCo2crZndMTaK6bc3l7c6ewg
	bNoMuSNdqNbHLmMNOl0dqAyrvM6vy0sc0mQVPFOpRyNIIZw2rcpBS7h9FNpTD+1QB
X-Received: by 2002:a05:620a:450e:b0:947:b201:fadb with SMTP id af79cd13be357-949ba9b7434mr6818084585a.29.1796073798763;
        Mon, 30 Nov 2026 13:23:18 -0800 (PST)
X-Received: by 2002:a05:620a:450e:b0:947:b201:fadb with SMTP id af79cd13be357-949ba9b7434mr6818079285a.29.1796073798275;
        Mon, 30 Nov 2026 13:23:18 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88402ce9sm792580515e9.0.2026.11.30.13.23.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 13:23:17 -0800 (PST)
From: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
To: Mark Brown <broonie@kernel.org>
Cc: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
        Ravi Hothi <quic_rhothi@quicinc.com>, Jaroslav Kysela <perex@perex.cz>,
        Liam Girdwood <lgirdwood@gmail.com>, Takashi Iwai <tiwai@suse.com>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
        Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@linaro.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, linux-sound@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        alsa-devel@alsa-project.org, linux-kernel@vger.kernel.org,
        Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Subject: [PATCH v3 05/24] ASoC: dt-bindings: qcom,wsa8840: allow one sound DAI cell
Date: Mon, 30 Nov 2026 21:22:39 +0000
Message-ID: <20261130212258.7376-6-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130212258.7376-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261130212258.7376-1-srinivas.kandagatla@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA4NiBTYWx0ZWRfX2RwToCQs52rt
 2l5CfLehhOlqCL4myPqRCAzgGc/z3xQ+RkvuUxBwU9Ub+Pfijz7jrIg1YnpeSh916Wbwl+g7Kui
 5llum3+L14UjAgY8jiUDpI15Eeq+Gwk=
X-Authority-Analysis: v=2.4 cv=BZ1NQbt2 c=1 sm=1 tr=0 ts=6b0de947 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=kSI3p4Jxhxt2vPjtXf4A:9 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-ORIG-GUID: 2zbtt2wt1eSWf5nu7MokB7nsgklqPIGc
X-Proofpoint-GUID: 2zbtt2wt1eSWf5nu7MokB7nsgklqPIGc
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA4NiBTYWx0ZWRfXyoEZFS2EZDiB
 wm+kSDF76KPKCwMe/cs5c5yHnPjzeqwExtzXRViXgfdtLSZxbAOHUc6S3Uiq4TL2lC6rMkeR3oH
 Tuyi2aKB1Q/iBqzNWxS01ohsfLnMhqg7PqRb9EG2utnsijeIRvCE+wbJ2HA0qIZ/6rCMp0qtqhn
 GgcXdFBHjG0hP0+FOL+i8jVyvzyq5Y0ruoZL0gG/R/z4qGST5P59hLDwQ9/EFgrPprUkDnGXiFV
 gFef6gwE6IH12ROu+Deybz/i+kB5nXQ1wQmJyf0qS9LUxSqbzM0x6hOizR1kVefrZ3drw9pwW74
 TDz80XOZZzk6DxeW8+6VfD9Y5QrKbk+KEh2JikYDIiACFkhlMo+ENZizESMPNwkkllcHhAnv0p3
 gEAvhqMEz82YJDsjkZeXuWXziIlya83lhJKX7/vOb+5hBDmwao5/PScZi/V0BFMj2vpIUGYTLXK
 7j3LFrhEY4DGfGW+pTg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 suspectscore=0 phishscore=0 bulkscore=0
 malwarescore=0 impostorscore=0 clxscore=1015 spamscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300086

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

