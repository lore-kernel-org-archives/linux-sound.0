Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796135346;
	b=utwC2fj+y6+hhzqrlBZYlGaqZlyGRDn+6MrbvKVaTBMz9ReciZNd9ZLQFEsqtuBiaoev
	 N+fCKn+ARusCDzcxShvEairf8XxsAovVedkhGL6ACqOPaNvhyCeGsdYPCnVgCfkuJTQsA
	 fRQRxVt0dVM/EVvNFxNKq6eR6ahqqiHsaS9i4lLpHZssJKRP5Ku/MpRweTBKXs3C2lkU8
	 Wqn7qdvUJH7U59dWMpOr/SBtMRy+ebnjuQOaEz3VV9AkTsgLVutdv7jmFb6umS/BuoMfv
	 6y3FkPcn9r5ayR/NcbvMzFPl3cvREsUB33KKzh6ef7tOOFuuNq0bR9qxIxr2WN+4EGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796135346;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=QhLwyYqxowFBZ5mCyG6qrv5mL8VNFZWfa0/y+5cZRFk=;
	b=XG2b8mUOD/4MHJFJLcsNQlDpANS5TtKnOupJeWMtdxPzv6ux/8JRGNHDKlJyC1WzKNvH
	 WcqWKOy49aUMIJuqOyuDS4rbkm/tiqwXndORI4GuAwEkMw2TC2bOgfnHQpian6pXnQzjW
	 Lr6sFpsu0TLWVerGDdha57KJl3CwXaAbZHfo12xDevH4ReHrvbbFO0kzX8LBcniQY7x5D
	 ZQvB9T8xTZkeIHXG+l7YeOMHIaSWYEMGo8s4NbSYThs9GSBBNXgzV5ys5Q6o/ixzj1HNp
	 xto53WvrXnqW2gDG7zt00glGLHFG0Gl+In3Og/1BuYJm4+MfHlcQ3L0CXjD/ryX779g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SP8tCqC2;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=awBOqOIf;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68E1C606A332
	for <linux-sound@vger.kernel.org>; Tue,  1 Dec 2026 14:29:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68E1C606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SP8tCqC2;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=awBOqOIf
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1D1lfP1301765
	for <linux-sound@vger.kernel.org>; Tue, 1 Dec 2026 14:29:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	QhLwyYqxowFBZ5mCyG6qrv5mL8VNFZWfa0/y+5cZRFk=; b=SP8tCqC2J6TtRZCy
	K+dxlUNsOtBvLG2IGHUXX9HBwW5LWbF1EEq2o/ByvIX2XxH38Xo85fBWnR3ReBU5
	BuGBgU+sqmHlS2we8fOLY31WNCt2fDFkVbCho5xX737Lf05SN4mqqaOIW6l1lopx
	tq8O9/YzjdMdkYncl6QZXOqM9fbPtuGDoO7Wuv/vvNEv1zuKRxVs2xM+lK0P/wYT
	7FKpduFU7wiNAfAPgCruP5fcgg1rIQpHPbi6e8qvNKB5o9hSbmfxjbqGshFC3TfN
	vhXwAGBnxjDzTDZbaJvXE9DGi+IjUSAuUotq3kSx1vkhQ21xFg88ixvkA3B7vE7O
	nIt62Q==
Received: from mail-vk1-f200.google.com (mail-vk1-f200.google.com [209.85.221.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9sa21ukf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Tue, 01 Dec 2026 14:29:05 +0000 (GMT)
Received: by mail-vk1-f200.google.com with SMTP id 71dfb90a1353d-5c9e0f047a6so466429e0c.3
        for <linux-sound@vger.kernel.org>; Tue, 01 Dec 2026 06:29:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796135345; x=1796740145; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QhLwyYqxowFBZ5mCyG6qrv5mL8VNFZWfa0/y+5cZRFk=;
        b=awBOqOIfXhXF+UQjJIMbzusNwfuAUSB0clxJKniaya5NWWzOoZVqeXbN9YuQxpPBwn
         UuCPyfYHxxFunk+er4znQUFCWQ2j/puN4TKRLblRs9Iy/w01gLPRMrZ8wqHvgqbZDJa6
         dweCC4245KmmzXFw5U9JxVBeTeO+Z1pHZ8OX7TQ9nB2iq/+ZuoDOkkCILr/kvmMhtxJj
         43/dZ1tb+owMklPUxhr0lU0W+o3Ksodfeg9s3RH4JGVX/Dp5MlrBf68pZyNGyww8xMKu
         GciU7CExVHjYlBunUgScueEAPqH3R1rZeJfiCn7pXVQnviS25SDyJSF2EGylON57e8+J
         jd/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796135345; x=1796740145;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QhLwyYqxowFBZ5mCyG6qrv5mL8VNFZWfa0/y+5cZRFk=;
        b=zndk4T1RoOOt4L4RO361ASlGkl+h0994LUbbutIr6B1CV8O0A6l6yByVprckZFVLQQ
         PbCuTHD4KQQfcbJFnV06+qVkMdJR/AlGbPisIjV1SrxMC9X290kBm4w9Hh6yZY+qya9b
         a7SgKH7GbOSGjAQ0PpZ9XKToRaP7zzL1heLCQMzsAY1WZ09V+l5N0A9lJKRUuDFfgeLd
         HkdF/yrSue3na4NLHrErXjQh59f0ZnyaWKphE4rcfuXNg9DoQgH6wcsqVUPOCF9+mAea
         rzqvxFZIDWsfAOYcQ2vlran0iCVQu0OEeYXReaQspemGEywVID0vb4qYnotEp9TvyDca
         VFUA==
X-Gm-Message-State: APuU4Z8sSCPpixi0Z83KZqAttQKTNUxbsJYljYIICzdIzXN8lEBgYwzg
	Y8CI+0PZcZPULmxC+DtljPV/XXRAhnjmN2YQ2arkNoRZHbM+85qofsSzXyh3z/jg6o3/l4BlXru
	+imoa+0FPC2YQmMjTeGux5ikXYfzopRdf/Hivrgy6qfsvJx1Ul37IZeuNex+Fsz0sRg==
X-Gm-Gg: AZFdTZfZggelwbkx7rNyfoH79c2Q/w9lX+Qh0WsRrLZvJhjVbSPStou8iM1kuWyXHop
	XLFeS3qKJyYuwqQTdzZw4DJgBBgzzvd4/Mk/lhY0oFtzmAVdToGoZRijRzPM90Ct6TTy2lDIFBX
	SBUyXKDsWTSCeTZicna/4nssNqcTDDDlop1wJQb6PQGa3lXEr+NQaLSKC17pUtFa2lb32VyVl8l
	qsWfC0rUe5U+AoB5836Lfjuuyqg5JNIt2Q7SbbUsEt+CS2oyqsYxL/PqtXLl5QyYPf6naou9Ea/
	wq15XTh+QSf5ha7wtIHp5hT5YTSMN+iGR1sqDSfkoUvwveA4UE9JgF1qXfHaKCYbQin81oFxWG8
	Qso0xV+9yFEChofCmg3GsZEZwmUoODZyXcb0WB66SQ2+yZcESezy3GIpebE/TLCWlmonP8w==
X-Received: by 2002:a05:6122:6107:b0:5ec:e6be:d626 with SMTP id 71dfb90a1353d-5ee8ae0f76bmr27607278e0c.2.1796135344617;
        Tue, 01 Dec 2026 06:29:04 -0800 (PST)
X-Received: by 2002:a05:6122:6107:b0:5ec:e6be:d626 with SMTP id 71dfb90a1353d-5ee8ae0f76bmr27607240e0c.2.1796135344103;
        Tue, 01 Dec 2026 06:29:04 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513acfe25asm1262054166b.11.2026.12.01.06.29.02
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 06:29:03 -0800 (PST)
Message-ID: <5e5ce92d-c33f-49fe-b6cc-47f789759bef@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 15:29:01 +0100
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 6/6] arm64: dts: qcom: qrb2210-arduino-imola: add DP audio
 playback
To: Riccardo Mereu <r.mereu.kernel@arduino.cc>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, Riccardo Mereu <r.mereu@arduino.cc>
References: <20261201131212.161224-1-r.mereu.kernel@arduino.cc>
 <20261201131212.161224-7-r.mereu.kernel@arduino.cc>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261201131212.161224-7-r.mereu.kernel@arduino.cc>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=A8/5rKWG c=1 sm=1 tr=0 ts=6b0ed9b1 cx=c_pps
 a=wuOIiItHwq1biOnFUQQHKA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=QRcJuNPln2B67cfwCdsA:9 a=QEXdDO2ut3YA:10
 a=XD7yVLdPMpWraOa8Un9W:22
X-Proofpoint-GUID: aUbtCQoWWZm6FACYOrDbgpac0k38nvaR
X-Proofpoint-ORIG-GUID: aUbtCQoWWZm6FACYOrDbgpac0k38nvaR
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1NyBTYWx0ZWRfX8HLkUdvYSsD1
 EBJq8ExTU0uxaaMjRA1bk/+pLLWLxlNy6ytANr3Mn+j8rTq81oBs4wzd4DfphViq9cESIZCx/G9
 JaQph5g01LgZBJs1jcqgId4HXsicrmU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1NyBTYWx0ZWRfX5jWobVVoFa4k
 sEGQ5yZtAL1N1A6VXOXQCO24YmqjSXSBASnlUPfhND3jrQxurlzPUpizmDbeKw66VbkyV0plMkW
 pHMkUvzJer4CkX7jsOv7dmmh89x1go8OLBoq8+AkvFapl3nafCQG3xHYVB1UT7l0LLkroJfKI7/
 moLmfTZRG16UAPSmS16KllQyU5cppekZdBU3zd73NRbwwN+OnJlPyKWmRTGZeTvx/SdwXtOe2b7
 dM1c1XBIgvBSLkaI9AjOMREA9cBX7eJ3qFuI+srZX1Gw2ZqsFxJUO1F7hC9Tjb0alEDnZxLMC5G
 95EoPJXhYerejlEIMUvTs9uDz6NIl6UPh+55Fshd8HAmtf+ISdwD+mgpEBtQwEIFjq29x0bQB1u
 Wznt671ummGPjIqSo/PjTj8o3vHanW9j3sUHZPN+9QBMm9e/P6MYuS/plMSUf3X00Lj4TX+xEAw
 PIVFux5XcJM7CW6dKhQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 priorityscore=1501 bulkscore=0 spamscore=0
 malwarescore=0 clxscore=1015 adultscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010057

On 12/1/26 2:12 PM, Riccardo Mereu wrote:
> From: Riccardo Mereu <r.mereu@arduino.cc>
> 
> The UNO Q drives DisplayPort over its USB-C port through an ANX7625
> bridge. The bridge takes audio on an I2S input wired to the LPASS
> Secondary MI2S interface, data on SD0.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
