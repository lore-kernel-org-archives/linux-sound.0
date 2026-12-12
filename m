Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797097551;
	b=g5nuanN2W/U8zMkjisdh0ouxvzhD3UJ8Bt7Q3B9CY0pxXMQJMBvuSauU8OAyrxOKObPZ
	 apw16w3Nr/V15TBnxcLdyctL9sWbcWl26dBZIX7IRF/EwX7vQwrdBEoGFMkaVfXxsCUBa
	 vHEublBCRJPy97rTig5VQMevbLqA8R1iiR9HQ6bY7wGXsPjQgBO01Hecb/PrSly7aeIiS
	 4BEvMo3D6Toxh8Q/HdcaqRyfaqOUlGFXIZKXJL3+9MH/Mi8/z0r3F7c7/ZeIRHcMj3lpU
	 MCE+HuX3fCHSEMF9bjQATAAieKpQ+r95GVJQtrpJgyApZ7Nga24dJ2+WH70E4viX80w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797097551;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:In-Reply-To:References:Date:Message-ID:Content-Type:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=SKzdUEok92ZKhouE8zhKtNoZglyXTqgNbOH9UUH9+CU=;
	b=B2zzgYrTi6WIhIvEu2iI5iW0DAlpaPfoBFVv6Us4XwgPM843ZMiNezhnIDeqOZP/QSJI
	 2hiUON8TRFfnYDlBRQADbc4NTEEDUZ0lVwuhutqy2sdhlZ50jldERPFuCK1EP0zCMmUzE
	 CCvxfbaptDaPFl4FTZ1StGkPbQlLY9Z4zAY/sEjUYyZGYyJuFKv8b8AlnnXYE12gvzVkV
	 iXMSKjYgTSE/dInEYWYHJH2H3vU21tcwsCA1ZmK7PyLb1c+UVet75z9v6oaLOJX9W4oIc
	 VHg6BY/YPH1Rqa6jFLmLbfSUbDlPp7vLMg0jflOFqgyRvcdol/keKZ0bPD+nsa0djfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=G98nrt4V;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Y2WCtjvj;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3245606A335
	for <linux-sound@vger.kernel.org>; Sat, 12 Dec 2026 17:45:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3245606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=G98nrt4V;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Y2WCtjvj
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BC58XIt2106640
	for <linux-sound@vger.kernel.org>; Sat, 12 Dec 2026 17:45:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:references
	:subject:to; s=qcppdkim1; bh=SKzdUEok92ZKhouE8zhKtNoZglyXTqgNbOH
	9UUH9+CU=; b=G98nrt4VAsNXUmHjp7cx5WZh5cK2lGMHNXwJUo7O2XfCr9ww+wH
	98ZyNarvj5IY+rklbKiYPdOO0vb8uwJIf9ZWfKsnho6NJWEWmOfyZJ5kiWxHpeuk
	B/V2ddbV4KIi25m4xH5R0dD1fbg1qH4YAwMEuH+p5wo1z8omcOHxGOpCrbXY8Shp
	HQFG/z6SIow205W4ATEaHD74aKDmMY19m2uPRGBP/0gwGo1TWmRJKgVvJ/PqNxX0
	WkvKu4EpUIA9Au0YQMOdjuMnzIdzK3OUm7Ao9CJwza811AcScjyXLpOv4anlFRgH
	EEbESB1SeoJcX/VT871/9oVosAh2SW1T0fA==
Received: from mail-yx1-f72.google.com (mail-yx1-f72.google.com [74.125.224.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyj315kt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Sat, 12 Dec 2026 17:45:50 +0000 (GMT)
Received: by mail-yx1-f72.google.com with SMTP id 956f58d0204a3-67a781c1069so3566568d50.1
        for <linux-sound@vger.kernel.org>; Sat, 12 Dec 2026 09:45:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797097549; x=1797702349; darn=vger.kernel.org;
        h=content-type:message-id:date:references:in-reply-to:subject:cc:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=SKzdUEok92ZKhouE8zhKtNoZglyXTqgNbOH9UUH9+CU=;
        b=Y2WCtjvjrNjyyDF39CdHikCvpBqcJ0UR+Wxt9zFWjIWlWeBLBNZ9L4LU7o2TYSs1Fn
         ds3IOuSOuxlSk4DJsMgeAA938LPlOa+Ur2cRJsxDMH9Te6rFfkDxj+FYjUhMPaMRRGaP
         nOKMV5UH2yyX+sifGtf351/op354Mwobu6DMufAPwUCFHPYdaeYafkxMrbc59cB0Gqdi
         so0pM34dpp5x/ZI4pBsh5ymfDVgxS8u13gC2MghiUDU2Auqls30UPTNt2xFekh4AAgYc
         aruCugg9UUHUH88yOQaI/9iI0KYyAFbMkVtxnarPblv/xzmk0K9pB/V6H+ZQrCMc/mCo
         TBBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797097549; x=1797702349;
        h=content-type:message-id:date:references:in-reply-to:subject:cc:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=SKzdUEok92ZKhouE8zhKtNoZglyXTqgNbOH9UUH9+CU=;
        b=EnMhKoR6W/O686fywDfOYbr66ksQXOrMvwg+jOLbtdx5aK7EEcutecj0QXxE7sEtXX
         tkx21VnUfXNG/B2zajs58GFtRuwLEmFhfI+mkWtVKLjKQgMirqNbWGUO7jGWWG3a2/E7
         oJ2KeBwRvbRpilwf6umvsjRdjb48g5Gic8Im3dJqW02spXai+bqDsb99YeVK7Rc272oz
         RoiWcZWeNdNZRpm5G1ITTpu89+26aBUn3Et3zENtKZ/MIdrdF8tIiDwieeQHU8eTLKkz
         wrD2Wqg95PiW360w8HERI9Ikc4VPWcVtZwDdTxmkAcG1kFhBLRt+8eCt5M3ipGgNJQ47
         zt2g==
X-Forwarded-Encrypted: i=1; AL+hErHcjqNxz5VCl2A44dLrylgnOqq4Y+rScrkHHNHSpG0ULpgG1hZkF2ez5SHOQFToPIG+NcNuE+gqz7GeRw==@vger.kernel.org
X-Gm-Message-State: AB4q+uFRK8B+50KrqbCSm5zuskEdXTPnMRSee755Taz0jK/E9QmnTVLz
	1PmrDsAmlsyyFeiFavZDO6Av6pV1vbXeBVwYmvbBvfN/Ih/qNjuyl2cjzNijKQgIYGS+q6vUZ50
	4hCYjvT4b/Z1dT9faVuM0c6TnUHQdAzlsJyU1fGwords0Rq7WS8IX8EKfJGYtXQ815Q==
X-Gm-Gg: AZFdTZdASMMemAT/jW8Ny/WjS/0Xz8mEXlPzleHNTcPQSQ4z9v8W5zd4OnnZcGBYYbB
	AVsN9iib1HZETVeyiFzLR5Tw0KP9iJqvW0xkXu26Ql2lOKCOz5MMct0DkAKbMiRV+3HB/oNtnQG
	5hnbUx/a/yBaBLGQiWTOu0qr8zR+qsB3lXe77bwTeT4JMyrMtMLNh/Ql2mZkf+YnAfrjmo0ayqA
	uaUXt+KEl39zpmytjZE8pCHLJTdBOog9pt+lIeR8tddu0d3OYhtftq1+U25Tjbmszt87ecMVP3f
	pkAPw67PSeyw+9H10JOw23/Shs+lFkFA+cLhDhBud9Fvn23JUEzryLsUkhSWN5I2WFzZ2njXXzR
	n2bG0wzv3QFwMuUeENz9yL7s4cPbmmv11BEjsfo+Ndc66rIzbtuoys8Sd7q8xgjNGtlIEPeEEX+
	HuK6aBX7+gmj/zvKjRYrSuNhLlxlxbw4X4Not5zGxw6+/t
X-Received: by 2002:a05:690c:7488:b0:8b4:cc2c:9094 with SMTP id 00721157ae682-8b777466fa3mr6427727b3.19.1797097549004;
        Sat, 12 Dec 2026 09:45:49 -0800 (PST)
X-Received: by 2002:a05:690c:7488:b0:8b4:cc2c:9094 with SMTP id 00721157ae682-8b777466fa3mr6427657b3.19.1797097548501;
        Sat, 12 Dec 2026 09:45:48 -0800 (PST)
Received: from x2e.localdomain (108-208-224-205.lightspeed.gnbonc.sbcglobal.net. [108.208.224.205])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b77b7fac42sm3616127b3.7.2026.12.12.09.45.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 09:45:47 -0800 (PST)
From: Tyler Baker <tyler.baker@oss.qualcomm.com>
To: Prasad Kumpatla <prasad.kumpatla@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-sound@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH v1 5/8] arm64: dts: qcom: hawi-mtp: enable audio playback and capture
In-Reply-To: <20260923084627.748920-6-prasad.kumpatla@oss.qualcomm.com>
References: <20260923084627.748920-1-prasad.kumpatla@oss.qualcomm.com> <20260923084627.748920-6-prasad.kumpatla@oss.qualcomm.com>
Date: Sat, 12 Dec 2026 17:45:47 -0000
Message-ID: <179709754712.1586321.16604995993781061279@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
X-Proofpoint-GUID: OzK3iwmRnbL4yxgANPUD3W5D60Qs1x1_
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA3MCBTYWx0ZWRfXwNGaVdmeBVi9
 RnFV+xL+2pbU3ki+Uf3CFyXT7evRv2gDOMSXuP2eEZPctIThxtgGFci2IDzP4c2Z+V9BFGyNLgs
 5p+bdmyLtaGU+XkhRIcP9B6ifx+X6c64TlGICXfaLZYn/D4AbBKdFjRtAmWsq4G51HMYNQuGPK/
 fYXHLZeaSQID7wD7yx8qg4i5+pPbL8Ok2D5g1eBB7pauB+WOayOiHBb824iW3Alz26hm+t5D185
 o/8AxVgvNsBNJOjvfEcJd1W3F5wh4erjdL7+rkAx+GKFgEW3Q1oic2C/h8Y2rpT8LSJUfhDAZA4
 jVKuCq4fzIQUnV3Sy18kFtIgt44qcLQJOBCgSnZWA1X9j7ckPHKEY5fTesMByQM8Uod/ny8SFIc
 5FR1sh1tSMPZnSlueZZFf1rUmasWJVAUqoYaNcKOKwHZ0u8C2ml9L7wwzG4PUpiyhGvCN3ULdy+
 jq2ZGSe/s/6VlSdOBfA==
X-Authority-Analysis: v=2.4 cv=M4HYuCws c=1 sm=1 tr=0 ts=6b1d884e cx=c_pps
 a=VEzVgl358Dq0xwHDEbsOzA==:117 a=PFxtTy0squD/fJwW5Be2sw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=sOnDfXEmMANyBQqeG2kA:9 a=QEXdDO2ut3YA:10
 a=uujmmnXaIg8lM0-o0HFK:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA3MCBTYWx0ZWRfX773/nn2LD46l
 n2VBrKICoi45xvZnvm7Gucm6VLw/DQaOvW6MwS2v3Sz3WrOYnEUkqd2EcqbdY+5gXXSua6mr3jU
 s6YMiUf3t2TO2qJCyCz6U0ZaNvC/rWU=
X-Proofpoint-ORIG-GUID: OzK3iwmRnbL4yxgANPUD3W5D60Qs1x1_
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 malwarescore=0 priorityscore=1501 phishscore=0
 adultscore=0 impostorscore=0 suspectscore=0 clxscore=1015 bulkscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612120070
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list

Tested-by: Tyler Baker <tyler.baker@oss.qualcomm.com>
