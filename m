Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797543788;
	b=dG+ZL8J6YQffkiA3d/EIFaIIPo5TjuYBBcCqqw0+5qe0qRPJ9NrHN24oKaWKG0QIbFsX
	 F0H0wpwK5Qf50ddHpkFERbXh0q8qRya2YqcX8swHIGeCwKaMftWr/1p33eG/RYgWwZqgH
	 FA0Hk2vRuL533F567ik7715H+Q1c6Pam+X4tRRbP97Nva7Dsmm4h7y2mKYjG3O/sXNPIc
	 VUhakqLsAp2ipI9S8D6ReS3wM9fOMicXKujuLNFfOo/yQ/YVHzUSz7KXoGSzkL/ypYZf5
	 6SOLk5rErvZ7jhNXpS3OqEyqtUUUi1LB5PNT1cBZaGBvQCAU2taeC2Tvbgx9ftacN8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797543788;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=GftTYxFGrIozA5Q6vY6RgBopDzfI1wTcC/5t4RJnXHw=;
	b=L7fw8C2L6KGSq88x83lpu3OPutKXBjCmggkYzORtBwfOoY8JHl+qhheq5WtxILX1y5+s
	 qIPN8PNYSlrVuwt/zue+z7s6hKJYSNjOKPGnijvbhBKO9VdR2QAT6YCGwXHvT780yHd6k
	 TL2L1zb/SA/HivBwgcjw1U4oenGMh28Y1ABkNMAP30l76Xyx0ER6MiX0j64hdVo5NjPRh
	 ugrBOSTygniBR4sjsgfejKV01t9auCasdvvZpJLiu01IPkEIAGulP44S6BcD1mTUvmjWt
	 ZyjNNFNqVWI4Dg7CbDP78+311fhtMN4E8MxWmFXWY77/Mb6VaeKFhJ5h+4EqYx9ZoDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iy+LJxIR;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VlLNiiue;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8295F606A32C
	for <linux-sound@vger.kernel.org>; Thu, 17 Dec 2026 21:43:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8295F606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iy+LJxIR;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VlLNiiue
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHJajIo224845
	for <linux-sound@vger.kernel.org>; Thu, 17 Dec 2026 21:43:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	GftTYxFGrIozA5Q6vY6RgBopDzfI1wTcC/5t4RJnXHw=; b=iy+LJxIRY4zkqj58
	AkT1Eiq4QfZMhRcCRosVSKHGIqDtpoqMwT281ekJYk1N7fykPpqnsxh/Rg0JFBwu
	6oOyTyoJWRW3QgSGrV91CHUnwvWfiXUKFTG7qncqd5vggAL24nmu1uwZN8xmnnis
	CxMt1SEq/gwSKQEToqyzJA0QxC7ZFg0Gdb7FJtLU1fqr0w+stMFMKu9H4VtBHga9
	TfP+cvCQz+Pc54GFJlJPsR1h3OjLnPIjPxDWRfG04qU4Ga1aiEBUY1HCv1TVJMSW
	AHBcfI+Wv55bvalM1Dogk468+S3Tv9/DdoAQaeKdU6GrmFCu8k6ce7y/lbYRedkt
	gKAC0A==
Received: from mail-yw1-f198.google.com (mail-yw1-f198.google.com [209.85.128.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmhq69v2f-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Thu, 17 Dec 2026 21:43:06 +0000 (GMT)
Received: by mail-yw1-f198.google.com with SMTP id 00721157ae682-8b4ca583164so19551337b3.0
        for <linux-sound@vger.kernel.org>; Thu, 17 Dec 2026 13:43:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797543786; x=1798148586; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GftTYxFGrIozA5Q6vY6RgBopDzfI1wTcC/5t4RJnXHw=;
        b=VlLNiiue8Bkk87O0qOCul9PL57pyaeCMlr4kJEuMybp24v1V0MhcQJ2mmqk+7dfXE+
         NlN3k8droJEMUH6v+mTIFe8d8/pb539cOZ9/x4sKOKl5hMo6nN5TT0nZUSTbTA7EEQ5H
         h7+ji4rpwCssd/+iWnY1O3ZtpypgqE6xd6xOs8tQiIBf/fDnc/22NdivIDr8nMJ5t+ma
         INdbV3BiFD535iTsyXFNBsvTPaw6cQ0KX8fG9hMDmxrpLgp+xLxhROJfSDmsPduV6ZWY
         Cpvfuv7r2BuSyKRH7miDsJCBr4Ase2Ia+dXhvxO57fwFo3mE02cqfge6ikZOTO/j4RRO
         Nf7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797543786; x=1798148586;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GftTYxFGrIozA5Q6vY6RgBopDzfI1wTcC/5t4RJnXHw=;
        b=xwR9iCGyg0lOuZxO2HiN/ZiEqBJKVYVdF+ZdmQ+oSD+jL85Hb+HU5ylg+fI8Tt6i3+
         MebPPbDDguEVJlujvP09fJNTzvvU2hS4OmTsYzDwqKUN90tsqgfWhXxjGB/WY9jkZgXf
         5yM3WgwORgrI6krkP1lrjX+AfvEzEvGzu5jvfVHbna0zqj0M+aDEC1O+QQVX4dIiEKHy
         5US+BPe7DPXf94OEtHVQpVpwZ/2hd1aAOOzrb/Vg4E5X2KGeOGZJlO9AkWi2MGREM94V
         MEd6T9l5HoZBFZ4N0sH0uXPig/JAAlbv+PJbdZAyuQhPDzmCsPMt68NY2K8aINk8PYUI
         eUKQ==
X-Forwarded-Encrypted: i=1; AL+hErEM1XgwelyDnDTh9ZqlekC8srVBZU9BeydV+sbvHHwsM8splcCnz+8TeMUlu6hrE5Jd7jA/3bvM8L6NzQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uGAGfj0vkC7ahnyhO6VXOdLWIufkqZ1gQ+l6/uuNXbt3+jS4tKc
	XqlKcr/SRATxi6iFi+G0/i9700+oZ+nqpNlUHS4ayUfbrXAlfYEfextPIYRlVHk7Q+hhBY0Hvoq
	nuPAB4HQSaQI/yd5U//fhlF6BPbJNHfzUnJfWEWUjcmfRK6DO8YmCd68fkliOSoBKjA==
X-Gm-Gg: AZFdTZeN82ha3QKmDV6F1KNzVgLVAFDAoT4mlq1rYbvH10tQf88/YMvQou67Qgq6G+G
	p9wODe+od172MQud07tr393JRsHAlMn0j2+D3fpx9u9s5Og0WKEyu57BXeeiejqQnlQeLhUb+ZO
	1kLUNw1EWya3En0P9OEFZOt1RXBFYJYJdZrBr1BNoRQVKPf1fm2Bvw8/M8X9SRc5bdTjcjFeM17
	IJx8gLnGFqpwgCeIIJnkF8AQKLxk0A5C5iwbpIJCK4JC/UAzT6B3b041D69bu47TmedswlR/qi/
	qcLP1E77c05pMAduliwEtI261dXetDRxPokNFaU21z8z5fhJMr+hCRB5fTLVcSFrjPUIXiyeVK/
	8tQDq4p6MWOdaSCMf1cj1uAthm72KklqT138dzeOML5TsnjXrSJgF7MqtdIzsyjmysNYENJ54sE
	isY2xclMx94MNri3H3LSPIAetfpLpZoR9EPOuxry64Lg==
X-Received: by 2002:a05:690c:c511:b0:8b4:c9f5:523d with SMTP id 00721157ae682-8b7d89c0648mr11506007b3.19.1797543785745;
        Thu, 17 Dec 2026 13:43:05 -0800 (PST)
X-Received: by 2002:a05:690c:c511:b0:8b4:c9f5:523d with SMTP id 00721157ae682-8b7d89c0648mr11505817b3.19.1797543785129;
        Thu, 17 Dec 2026 13:43:05 -0800 (PST)
Received: from [10.71.220.122] (i-global254.qualcomm.com. [199.106.103.254])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7d57f799csm15453457b3.31.2026.12.17.13.43.03
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 13:43:04 -0800 (PST)
Message-ID: <6f18c41c-c978-4577-b10c-620f7216157f@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 13:43:03 -0800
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
Subject: Re: [PATCH v8 1/4] usb: xhci: sideband: fix ring sg table for
 sub-page TRB segments
To: Mathias Nyman <mathias.nyman@linux.intel.com>,
        Mathias Nyman <mathias.nyman@intel.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>,
        Michal Pecio <michal.pecio@gmail.com>
Cc: linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-sound@vger.kernel.org
References: <20261201-16k_offload_v1_b4-v8-0-aad08c457d7e@oss.qualcomm.com>
 <20261201-16k_offload_v1_b4-v8-1-aad08c457d7e@oss.qualcomm.com>
 <da3e53a1-1928-4681-be07-7c21a87d1caf@linux.intel.com>
Content-Language: en-US
From: Wesley Cheng <wesley.cheng@oss.qualcomm.com>
In-Reply-To: <da3e53a1-1928-4681-be07-7c21a87d1caf@linux.intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA4NiBTYWx0ZWRfXyDpISNlsra+b
 nS5LRUqTWJ/ukqOF3avWoZk3XsZp9vW8zHit/SHWAlpikY+V1dWMoEWAPbD54X7heJfjmBsEhzg
 QFixGvpb8JxohkYI83r595R0yVVBFDAYG5HprdqQbub9snKm0vFUd/tWww2o9/nwycMiv6qAC5k
 IKtcVtWV8OHcRYPCDc5DQOhbx+1TlsDAPv/V9univO6i/UqVKa4nbJbdcSniGij9agB/n4R1ZXD
 0MRB8ZUCX34cCrl5Y9E8hS2rdWaWXelOyutAMDeZq4/m2cOX0fl+SmRfMHsEyjHKKG2YC4imqDa
 SFpEWM4eU6N1U+MkHSdy2dwPBrQ87ZRyjqyqn2CCfGDfc63UfScuAQJogiISaWEs/4aSyPAxKeq
 REHdTy7QFmYt1eeIoJQmkZox0/4JN+c4o4pDyJje/ySPOObbv327I5JtEOX5XDokYklRNcFNmpw
 VuqS1apTiQ27J9Bkh3A==
X-Authority-Analysis: v=2.4 cv=fK+sTpae c=1 sm=1 tr=0 ts=6b24576a cx=c_pps
 a=g1v0Z557R90hA0UpD/5Yag==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=AagnfZ7cAzwbSeKNqbUA:9 a=QEXdDO2ut3YA:10
 a=MFSWADHSvvjO3QEy5MdX:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA4NiBTYWx0ZWRfX970PRMLR3n0v
 LndNzYHt9rrrqEam5xd/yQD3G7cKDe7czjS5dTiVVLZuOflREYke8vup+RSXS/VnXygmXAmP5Pg
 l1kRFeK+LrpFphY2NEVR0eXBqbWrDtM=
X-Proofpoint-ORIG-GUID: IZm0iA04NshPv-kviOaY7yd6j3db_z6I
X-Proofpoint-GUID: IZm0iA04NshPv-kviOaY7yd6j3db_z6I
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_06,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 impostorscore=0 suspectscore=0 phishscore=0 lowpriorityscore=0
 priorityscore=1501 spamscore=0 clxscore=1015 malwarescore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170086



On 12/11/2026 8:01 AM, Mathias Nyman wrote:
> On 12/2/26 00:56, Wesley Cheng wrote:
>> xhci_ring_to_sgtable() populated its sg_table via dma_get_sgtable()
>> per segment and sg_alloc_table_from_pages(), both of which only
>> operate at whole PAGE_SIZE granularity. Since TRB_SEGMENT_SIZE (4096)
>> can be smaller than PAGE_SIZE, these helpers describe a full page for
>> each ring segment on larger-PAGE_SIZE kernels (16K/64K), and cannot
>> correctly represent segments that share the same physical page.
>>
>> Build the sg_table directly instead: allocate one sg entry per ring
>> segment with sg_alloc_table(), and fill each entry explicitly with
>> sg_set_page() using the segment's own page, TRB_SEGMENT_SIZE as the
>> length, and offset_in_page() for the exact intra-page offset. Walk the
>> table with for_each_sg() so this also works for chained sg tables.
>>
>> Fixes: de66754e9f80 ("xhci: sideband: add initial api to register a 
>> secondary interrupter entity")
>> Assisted-by: Claude:claude-opus-5-5
>> Signed-off-by: Wesley Cheng <wesley.cheng@oss.qualcomm.com>
> 
> I'll cherry pick this 1/4 patch for 7.5-rvc1 to get this a bit forward
> 

Thanks, Mathias.  Let me know if you need me to adjust/revisit the other 
patches as well in the series.  It is an important step so that we can get 
support for using larger page sizes in for offload clients.

Thanks
Wesley Cheng

