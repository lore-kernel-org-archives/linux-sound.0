Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796636148;
	b=bUwWs6YUOSmlb16MzZ+KN61oTONpX7T4M0AqOWaDzMlMoQnVnuhKziWRKPxIW6wmVgMo
	 ZpUkxgwHp8QUw6v835ClQLBrYPWEuXPJdSgXDns4yc/cVsigD6iyVKtKd7KMjnVq1yN/+
	 aPTibZXcoaNyDFVLCRnVdtS+fk7G4XSmeI6C/0sBFEoWN6iRAtkaGE2/IFXYwRz4VYeT1
	 A+FbIv7cRzcq/fVtyq+eZVY0yXk6CEcsvt4xa2tLdmz8RuLEP3b1nZ/QzezqrK0w0bQ1H
	 7DS9viKcHCs3HO1uiuWsoXHg8tqxFuN5xliTFpbahedKkl56VGbQrjeuXcnYjOhMv9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796636148;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=5x197m08FTKyEnTt+lQru5b0j84PYMY5T65xd2DUj5o=;
	b=yac7mbXMXvShqsXQH44bjegMHzPWVDB6gYKuOFsVomyHOrfGNP9Uu/3p3B4WazZmU5ao
	 LdKLEDsiNtMhB+FAFNT/YyL2C8264EuENLWcP8ht+Fk39REJmSndcdzWDjuPvBqo6XXmE
	 l7LbIbrfjfQlWKHX30/DKFh6bxXtUYU0tVpqOilfYsMALJQGzKXuzWb3mzIntoiDyLFtZ
	 mQv8LAHgZKUY7gCyQCDh4P6rG71SjmBGWxFKhJHQhWMJqBzWzvS82H92ijvtuT4CyO/03
	 MfAcMRJPg3vDW3eCMRs8dcAvCrWyF7wSH1gxMgzamXozWbqpOaaFZMFUObG3h2iXetA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YGXY5Cth;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CISaICmY;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A42E1606A324
	for <linux-sound@vger.kernel.org>; Mon,  7 Dec 2026 09:35:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A42E1606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YGXY5Cth;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CISaICmY
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B76k6FC3275882
	for <linux-sound@vger.kernel.org>; Mon, 7 Dec 2026 09:35:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	5x197m08FTKyEnTt+lQru5b0j84PYMY5T65xd2DUj5o=; b=YGXY5CthpeOazf/6
	OYwOk2AhbFwIREZYdj0eXPeY0z3ZEtd+bksl8Cjeg9F9uA5ij8bU1hlLjec4+X+I
	6YXLnEDFA+KgOclXlK5AXNPiU1D2IhKWwbTToDRrX6VGWXMGt+w0QyDknHPq6Nb2
	adYlTfRIiMHECf/JW2FpEK7b0Nfa2n7COzFwrVZSp3McAgZEXuNbLnmI26WWOf4s
	Fc8uEavnxRBhzZPC6ldTftUnkrr/o77chqpm4tAmgdcNAiMZJTM9NwrkSciBIT+u
	pJLbcjxAlHEaj4QhuyDn06jgMnBG+O6ntCbAYFe6nUjrHr7lW+1beVDM9K7aq4o+
	5qzPbw==
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbn4xwma-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Mon, 07 Dec 2026 09:35:46 +0000 (GMT)
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-ce14a12973bso674128a12.0
        for <linux-sound@vger.kernel.org>; Mon, 07 Dec 2026 01:35:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796636146; x=1797240946; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5x197m08FTKyEnTt+lQru5b0j84PYMY5T65xd2DUj5o=;
        b=CISaICmYgD3LEWbeFdCWO/q4VYV8H5vigfstE5dxmlIkbqfRZmMDQJOLs0SE6C117K
         cW6Z8GFLRuNem35qKNSErpbyGg0oFQTRNRNtgtd2lc5qWbDh/MUwjNphitkqh7S+dh4D
         aZQ0t2XJHA9ubNeuTZT9s+WeQe5z0Y5DlKp3KgUNkY6ti3z4J92XEUXb4p58Oyi4WPOy
         +ZXWyP/C+5G+p6ZFgEeUx+lhVlwZzQ4z5J0T22IbnGGzPuVArNfp2K1TuV8+a70V7rgJ
         cyYpy44I13dOvs62/9yo7drr21yQEol9U6bXYN1SkPfkM/6fnt1NoukrO8xr5yI7Xczf
         P/7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796636146; x=1797240946;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5x197m08FTKyEnTt+lQru5b0j84PYMY5T65xd2DUj5o=;
        b=Z+WcsOq5ZAMgk0CIpWuEEIomYjllZkmn/j5kYXghuqYAA0Z3cLjLakgnTYsVHUh0da
         cBo0BpNCFhsK+uYtSlrShbjYFMqC+FaWRPBb5kduoMXYyuHXb68iiGrI4G73gq1+JGvM
         FIXINVs9Gk34GMXNRm5r0GtDhRqJ6zk7hb5fscIQodNWg7qMWI8IvLpakJU+OLXIrzsa
         T1Si5Z9ffRgDOEf887ryeLnl0QCfuudiHGFmIl2rggpIUg3LWwcGdy4SbEkDAb0s1ZPk
         b0aZSlMOjJlsjVNhJOqRelUEPH1rbokFbDvC/Vja/k9ExegNCRyLe7fC0v9+GsLaqrGQ
         RVIg==
X-Forwarded-Encrypted: i=1; AL+hErESQjZ7NstU2s8EyDreB4gQeHTSKEjQsAS+MqyKbOzxMT7QTfim5ft97vV2eu8oPHwbQVNB/UyDY/jpVQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFzn9BN8KRvkTbuD4M7zII09Dr1ceY/wWxUa7HFksqFxPypEmkn
	h791u+qUQ9ufUQBa9MY+f9sW/pZ2JJfsmUyICswojoJ5nGlWT6ng6KOKl3yx07bGGvxMq97JFA4
	2Dtq09YJPjBE4hKNp28HqTHpDfDc6Zw28jWW4wOjkCxFuqGWVVPzdRXirdr9MebQZlw==
X-Gm-Gg: AZFdTZfUrxBawZCBzcnnb3IuljTPwYbMVL7w3S15ALOoj61/n+Fj3zwmNT14AptQGNW
	coRN5jiIrFvbQ7ywpt9eGN8z+v3sRXa3RUccgjX0x5wIth4YrYJV65phnOjfvMqy80mrA+OYgWK
	1H+QtjaDZPdJDJR+SysfTqZoqY8F1VpN+2nt0WFypoDGSQG0Ofcrpt94UAQMjOdpp5u8spTGScY
	jAeQoOXwk33hWRUVKI64n+ajUVp5JwVse0Lw7VbmlyEHbCXHXKdGces2aizUzP6fshCrVCrM4EE
	WK1nFfNk7Hvy4bSpL0oTFuGlka4AJsAfap4CsY3RhgtmvzAzd3Zq31Ytqnfzwm4YQKS/D02e4Dm
	YCY78IkxdBsuQ0ieI42DoKphZFwzJLqvV+w3IbNvKegTy69EthCUFM7nBUFTBS69PgNxNvMKGDs
	IGMA==
X-Received: by 2002:a17:903:450b:b0:2f0:b7be:24ac with SMTP id d9443c01a7336-2f1ba0c83f6mr64137605ad.17.1796636146137;
        Mon, 07 Dec 2026 01:35:46 -0800 (PST)
X-Received: by 2002:a17:903:450b:b0:2f0:b7be:24ac with SMTP id d9443c01a7336-2f1ba0c83f6mr64137455ad.17.1796636145679;
        Mon, 07 Dec 2026 01:35:45 -0800 (PST)
Received: from [10.219.50.126] ([202.46.23.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b7963001sm44963435ad.62.2026.12.07.01.35.39
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 01:35:45 -0800 (PST)
Message-ID: <4ebf1954-75ae-48cb-b6c7-5320b1800558@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 15:04:38 +0530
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
Subject: Re: [PATCH v2 0/4] Fix Shikra q6apm DAI under KVM/EL2
To: Mark Brown <broonie@kernel.org>
Cc: Srinivas Kandagatla <srini@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>,
        Liam Girdwood <lgirdwood@gmail.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        Joerg Roedel <joro@8bytes.org>, Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Jaroslav Kysela <perex@perex.cz>,
        Takashi Iwai <tiwai@suse.com>, linux-sound@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        iommu@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
        linux-kernel@vger.kernel.org
References: <20261202075512.3112173-1-mohit.sharma@oss.qualcomm.com>
 <6b7f9e87-2929-4976-b77f-de9fb482409f@sirena.org.uk>
Content-Language: en-US
From: Mohit Sharma <mohit.sharma@oss.qualcomm.com>
In-Reply-To: <6b7f9e87-2929-4976-b77f-de9fb482409f@sirena.org.uk>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: FC0TJOpWxRMuScNzXuwbShcivYzvfY8Q
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyOCBTYWx0ZWRfXwkR8lrnR6XXJ
 arUBZn2kDYgppAK5d6p625XJilJWissxkxkR8TPkEmFCxxSOqmP5PN/TN2PvwzgE7i5vMPoeKIg
 0NwrtnnJbLWet61GY9nhh1/A5TEa6nw=
X-Authority-Analysis: v=2.4 cv=QvLLTlyd c=1 sm=1 tr=0 ts=6b167df2 cx=c_pps
 a=Oh5Dbbf/trHjhBongsHeRQ==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=V1-wt2J2GonCyJzUp-8A:9 a=QEXdDO2ut3YA:10 a=_Vgx9l1VpLgwpw_dHYaR:22
X-Proofpoint-GUID: FC0TJOpWxRMuScNzXuwbShcivYzvfY8Q
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyOCBTYWx0ZWRfX0ECBPqEKdugw
 SUse2wcLPpje3rBPnCR9x9fdiL2k7nsyp0UJ5KdGRUqgfN/TXC31RryDiPnKaJ+VvH16uQ0T/Lj
 Bcyrvfl/JUModSL3fKtqCFZsVcwS2Uc/EBEuOVVRtDobteEn9DHxIcj1aJjnUTN8mfue1MNlA3p
 yI+ueFe6vnYzaRQUDW56iB80gvaci4F4/wO2WACBQxYqKCMdmuU4D6ZsODfEDbDJiVgaho0DKKq
 jDpXyJ+JNcZ7L/tx9AmZb9cSaa8iRG7HsBQER/p+DeVCuWYQsK4ILNlLawNK1qc05pkcR90IcbH
 8qjVZhoc/iIjWu3ttDGzlxzm0yQMN7pgc5OmVe1J8koBC8oRRQEqcaKvn3PJ3BS84jqdKjQfUjH
 8JDjcSEp8dvIRpTLzme1UjEHfkc/gvuCmVOoUOuI5bSZyvnjL5Qh10L5uwws6SfSRlxTQlLK/hP
 cijZr+ajU5KlXdxBz1A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 bulkscore=0 lowpriorityscore=0 clxscore=1015 suspectscore=0
 phishscore=0 spamscore=0 impostorscore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070028



On 02/12/2026 16:04, Mark Brown wrote:
> On Wed, Dec 02, 2026 at 01:25:08PM +0530, Mohit Sharma wrote:
>> Shikra's q6apm DAI is hosted on the modem DSP. In the hypervisor
>> configuration its shared memory is assigned directly, but when Linux runs
>> at EL2 it owns the apps SMMU and the audio stream must be described and
>> mapped there. Using the normal translating domain causes context faults
>> because the firmware consumes SID-tagged physical addresses.
> 
> You already sent a v2, if there are changes you need to send a v3.

Thanks for pointing this out Mark. I had already sent the v2 series 
before as a reply within the original v1 thread. The series linked below 
is the same and does not have any changes compared to that earlier 
submission.

I sent it here only to correct the threading and post the v2 series as a 
standalone thread. Apologies for the confusion.

Thanks,
Mohit

