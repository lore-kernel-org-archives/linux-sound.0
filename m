Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797097549;
	b=U7P1CyWMIZjmBfj3T5z0+BNkgNuAQ8IpTbAJYNZcPPEJ8tR5kLMO8ipD72pmw9IY9PY/
	 Hg56+aBPlrK5jrd0A3tEnHdViyZtL0TclJcSzP3sWUx5di4Azl0bx1rLeWHBpldKxRJ2e
	 GFmwtold1+ByB0pQpsrHSnV1NJ0u8U7kW9dVaH1eV0qvnfZVplLg2GeRZlzq6uu2gW4ac
	 2c0j3ywXDNcADGbesHpTpjF5N7WTC3etnY28VPCp90hJw5nVGa6Qkv1NOAcODIohNV/QW
	 q34+bA1MOOlr5PKzXX6q/r/YVddt7kCYylZn6TCcA72FLv2RkVNl0+xe4Jmh6c/tRig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797097549;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:In-Reply-To:References:Date:Message-ID:Content-Type:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=SKzdUEok92ZKhouE8zhKtNoZglyXTqgNbOH9UUH9+CU=;
	b=NXJiMqoIRpbwnkQHmI6d7KpJootfL0HaeDUS6bTRz+vT5qYhi+zgcxTQJTn1BWjWAC9c
	 2pOPd+OMkdEizQmqdFe1jQG5NyVu3/S3++sAszIpOe4ACndc4riLITqk3gSSNsngYnT+V
	 M3jUl1giZcN5hUbI43nLK9twOjpmrCjjfZeaIEMfvHXhNbKg8VbwkH7BuSbtMmdgo9fJA
	 ex2J5SaO7pzSO5ZtsMdKaG0k9kVoKvLwCfzsG/Fz5mv9456p49DQ5DnqHxX/vBr4+V+uT
	 gtg9Ko3XSJSGnxSIdhGkBc+Z9286VmJ8TKwk7RMzjsdxS62jUQeb75Jhfap6TdE/f2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XL7Nzcrc;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HFFnsDvG;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DA8D606A31A
	for <linux-sound@vger.kernel.org>; Sat, 12 Dec 2026 17:45:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7DA8D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XL7Nzcrc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HFFnsDvG
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BC58VQT2106596
	for <linux-sound@vger.kernel.org>; Sat, 12 Dec 2026 17:45:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:references
	:subject:to; s=qcppdkim1; bh=SKzdUEok92ZKhouE8zhKtNoZglyXTqgNbOH
	9UUH9+CU=; b=XL7NzcrcGCsNY40ntzKgA87WnC7ZVGP35sBUiLVAV9L0oqIASfG
	NUFiXkn38/B4C0m0YHXIaTk1Cox411FdaeFUJ8VEe8wmtKxNJduUQuvDzYXCrXFw
	oQlJtmnSS1FHQ2zUlaijxpxaRhpGKJVghCyDo99/nPWSB6/EZ3wq+OcAgPTrXGOV
	QS3L2z14wGmWguT3kIiRHTyZNlWII0Vb1/6pGyE+cpJvPCFgq61Lvqto4lA/aLH+
	5qb1zgxzoqNraHSlwxqEkaDnG/SHKRktZWaWxvud2iLREYq2xSXKw0Vc6UAJcsnV
	vV1qB8zj8PRe8zvLHMH/wmZgO0GRhBsQWrg==
Received: from mail-yw1-f197.google.com (mail-yw1-f197.google.com [209.85.128.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyj315kr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Sat, 12 Dec 2026 17:45:48 +0000 (GMT)
Received: by mail-yw1-f197.google.com with SMTP id 00721157ae682-8b4bfc0b441so28264137b3.2
        for <linux-sound@vger.kernel.org>; Sat, 12 Dec 2026 09:45:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797097548; x=1797702348; darn=vger.kernel.org;
        h=content-type:message-id:date:references:in-reply-to:subject:cc:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=SKzdUEok92ZKhouE8zhKtNoZglyXTqgNbOH9UUH9+CU=;
        b=HFFnsDvGM6DlX/9xHUeBp6GBwKYw8CgHRGyFoy2IvwiKpSOlZGaIyBPo9Z+jgZ1ud/
         DGW4rJpV6P7eoHEN4ChJGO3x8EfIrJRMLhmVivO5vVAHKa+fZqlra+wf7UYRn1Dr++cA
         n2OhL0UPNqTWoft4lH63CJeTl2LBRvnrBvzfCa3ImCYOij5m3vFVtfovAJZAb61KMJtD
         5Ap1jEign/3Cd61ClTmx1g+3kjqYArgXPIMYqviRwxDDCS5EBgKHHC4d55rjT47fNeNA
         4DpZiKr3nG+U+CFh1GXOex7/1Qf94UY8hAxhD3osSg/75wv70t+F5TJSGTflseJ7jxNu
         rn8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797097548; x=1797702348;
        h=content-type:message-id:date:references:in-reply-to:subject:cc:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=SKzdUEok92ZKhouE8zhKtNoZglyXTqgNbOH9UUH9+CU=;
        b=JXmrlsbuyF6GLNvNbQCUcsFS5lKmF/PGrm1sXvcd9JGx3f7Zqt3F18pBctAPA/UabG
         AmuWCUkt6kxdMOMW1fAyULXMHlMcgynTVydBj0YopiX9ygm7xn1RNBwJ9sfNc7p5SHgV
         pzdf7eK5JVLd/wVc82nXCaX+5kYYv7+ozLLvfyQ7gPEC2h6Mu146/ncgc/3Nq3WDlRgb
         QrcnN5eVj214yZCheuRcKnGVEkIW88NOwGNIrxeZ977i0tCNxyve9OgRTC0eVheJdwrZ
         uooGj8YPYPVBadSGNtRSDtPFVUV2FN0V7J039BrmXaMSzlGqY0eQfMMdLMO9E7i8bevM
         Jbrg==
X-Forwarded-Encrypted: i=1; AL+hErHIwh5CzRfUtl9Kf7FY4k9mZthkNI//+XWCb89i9IZa8R/KKK+EIEWd1UwlqQWdh98kEAoWT7h8GbZrZw==@vger.kernel.org
X-Gm-Message-State: AB4q+uGfesrTdlrTmVQ5t4rB7m0dsY2VST2uMpOD3sb2UP06g+UXexwE
	SXh5wKL6nTvoAPJ0wCCyhh1q+TUD5v8LWXHMb5YoFeY7oHSrf9dhiw0/XklbEw+8/LtV6KJvbL4
	/AMr0iHAJhuRX3bWzAVEOFdJjlef4ySmiaAR98Q/VNUEYfUM0Hfr8haHT2C39A958DQ==
X-Gm-Gg: AZFdTZftyCxBFWBAuHNb+xNeIZSJPSQFMFZY2Uxy/Vc7AIA9PgxjZ+hA32pE27sB/NG
	o7r4SWvFFEulzrvA6akGO6inzQzGCeYvQJ9l/LcIvIN2NQvClkL1WxybJ5rX6YEJpi2BxqIKfgs
	E/bjq209SBAS6QruiO2fFkLV/JidcYm0IDz9Ll5vpaOYk1yoHuaUIfTVnUDUIJvR+5NWe8SRzdj
	VBW2ctb8YYVCTk31csRxUUH6F4gqYy3JFmlzOCe+CrHF5c9sUBYHcXC54g3NZYw3l42ut+pXd4i
	RpCD57f7swNh/eD9qaS3kzn4OzCWMY0C+C7qovRoyjrhyXiw+w1Iaob3dh7+07mPzlM14JcS8yC
	9IE6HrhPlFniRU8YSJ6xKY6nRYd92lV0vySvGg53zHhXX2LMCuTR+EgaqKQgTr+jYubS6MFK+Zi
	krISGJTzDrBVbfR4XnY8pEt7p7KNZoO+3TH8EB2dEIShQy
X-Received: by 2002:a05:690c:f15:b0:8b4:cba5:fd6c with SMTP id 00721157ae682-8b77746b8bdmr4994557b3.22.1797097547715;
        Sat, 12 Dec 2026 09:45:47 -0800 (PST)
X-Received: by 2002:a05:690c:f15:b0:8b4:cba5:fd6c with SMTP id 00721157ae682-8b77746b8bdmr4994447b3.22.1797097547084;
        Sat, 12 Dec 2026 09:45:47 -0800 (PST)
Received: from x2e.localdomain (108-208-224-205.lightspeed.gnbonc.sbcglobal.net. [108.208.224.205])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b77b7fac42sm3616127b3.7.2026.12.12.09.45.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 09:45:46 -0800 (PST)
From: Tyler Baker <tyler.baker@oss.qualcomm.com>
To: Prasad Kumpatla <prasad.kumpatla@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-sound@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH v1 4/8] arm64: dts: qcom: hawi: add LPASS audio subsystem nodes
In-Reply-To: <20260923084627.748920-5-prasad.kumpatla@oss.qualcomm.com>
References: <20260923084627.748920-1-prasad.kumpatla@oss.qualcomm.com> <20260923084627.748920-5-prasad.kumpatla@oss.qualcomm.com>
Date: Sat, 12 Dec 2026 17:45:45 -0000
Message-ID: <179709754593.1586321.7819471941943711324@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
X-Proofpoint-GUID: tmwiKsGg3txhb5naVsWSY3mhYDIq26jL
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA3MCBTYWx0ZWRfXzl6ow8p6RAyZ
 iBiuVAVJZK3RCWa1XsC5QK0BmbZ84fjXyKK7wNhIqhwmUkteKg727qxYijWOO/UOocxU6eEjaHH
 ajgdOfPNSNlrxw50U+prdNilDFoCVMoKAt9gUi0Yf0e+/dhsrTLaBLXsLY+5QIA35hLZZcO5RWZ
 OHBZpnEppOeu6M/O2kmwo0gewWWBMs6FdmIDVqL418/Pg6JfKz3ZABLt2MuOlKueDvDfipjKQu+
 4rrjO2wSg5xteRxGUMj0ewcyevN2skgjkYi4/LqQflUE/x3PcmhNnVPwfJh3wnTj4g+cBP1/blp
 L6c67caNRUXRCJP1AuwVjvV9YkvP8aiaGrkpAIHz1cIGV7AeYM42D1r1Dvx8YDFITx7h+DN9PlL
 GTnNu7M9FFHrIw1B5SNPiCHNrqQc5Vkzf81gJl+Njh1bwWOBJ32yF9rvMS8JyMa5XW06sPoTH3c
 +fslFhycqPVspoXosOQ==
X-Authority-Analysis: v=2.4 cv=M4HYuCws c=1 sm=1 tr=0 ts=6b1d884c cx=c_pps
 a=0mLRTIufkjop4KoA/9S1MA==:117 a=PFxtTy0squD/fJwW5Be2sw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=sOnDfXEmMANyBQqeG2kA:9 a=QEXdDO2ut3YA:10
 a=WgItmB6HBUc_1uVUp3mg:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA3MCBTYWx0ZWRfXytJMUlJc6tJS
 KzG5Cffas/Ir6KddqM5qB/p9OSB8v4LJoEeTwFPS+JT7JbMrU3Avixda8jJOJC11CvL398EwplK
 JKyEueRxji/rX7KObe+aV+TIe5xFbaI=
X-Proofpoint-ORIG-GUID: tmwiKsGg3txhb5naVsWSY3mhYDIq26jL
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
