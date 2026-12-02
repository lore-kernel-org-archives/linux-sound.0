Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796212703;
	b=mlNvi5UyiUFhXrONkgKZB7rZmru80+66riJUpaEOLqssMKmRq1swSO+yhmVeTIz7o4uS
	 iy6w3Gv3bRUrnK6hNgKUcxHWoiX1b/Yz9xy7/qWKu8E/zGszRvtmF+TzPtpK+xHjlYyWb
	 INhQODw9+WiGFloZxW0PnckJb8HR8XBkpuodHYBTbC2Opd+rrHJxOcOvFRG/p11zdNQgX
	 BTG2YLgZ96v/jFmxmS4UHTe1VbSiaiQkPmFicDx0XluZptcST9zbzpXtCOw6jMiBs/Tpv
	 9yD5pjEjT9n5yenCPnYANjB2Iroi8Fzy2f0fTevaPuyns3HyGBDeQiPNG4Ygpkbgo9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796212703;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=iZN5UfeGSU+l+CJP9b5BXZYraCGlU80JU4yvS17w/5s=;
	b=ui9mxMABtIYiyRzLYSKr28bqFj0CzzaWIqaxJ2lhBsUkpb6fOGep04kE/IxXd5lhUyDm
	 uWAfakXN2g34UCHZGzfHcYewLf3ZBI76w454B/mGP51QRC0j2fDm6q9p5xpiSiPG3iO//
	 CTuLml33feUyfTYFkJex3QG7TUdamoywtCSxLlEfRULRtHH1IE1dqRNtyyHseIYw/l30q
	 7QBe53LfTnWjT09Hnb6teG+y8Jk8FKL5CayHaWwPdgXktz4SqF1nmdhRA1ij8ZdbUHC0Z
	 LkyB9eujQFfYasLt2Mmg6dedJhNak8yufPJQHdVaiPpwjCM936khbVoCjOgk/sJ6eNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nVSsVrE4;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QP6YKq4W;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B7B9606A323
	for <linux-sound@vger.kernel.org>; Wed,  2 Dec 2026 11:58:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B7B9606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nVSsVrE4;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QP6YKq4W
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2B5Kn84159978
	for <linux-sound@vger.kernel.org>; Wed, 2 Dec 2026 11:58:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	iZN5UfeGSU+l+CJP9b5BXZYraCGlU80JU4yvS17w/5s=; b=nVSsVrE46sOOYzQO
	RS+UbVOgsc/vYrBnZPOcShkC/f7G/uuZ3PaDK+ldJBo13X6QA+P8zJi4rTik+ipv
	vM2ILr1PZREVpU7U7EyYac0zpStD/QRj7EOnxDG9Qeyu0PPhxL/UCq6g68V/MK93
	+X0pi0YmfLl58WK14/mE7CEmAwGJz+U5++GPNfR+Bf5zUn7Uh2mRm/crGNeaZqOR
	7u99BHkJyfMZ6UgZH1e8BIJpS+id/dk1G3t4yQTDI8hq3BI+qHPhzc4FGv7ACxVU
	LhbfQMlb41z7b95yZca0iNc96ZLu7DYvc2cw/NTKYPoBNRY8yZdD1oEvumk0v2Pt
	DVr4jw==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jaj5a05ve-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Wed, 02 Dec 2026 11:58:21 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-93f2c0e6653so1191716485a.1
        for <linux-sound@vger.kernel.org>; Wed, 02 Dec 2026 03:58:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796212701; x=1796817501; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=iZN5UfeGSU+l+CJP9b5BXZYraCGlU80JU4yvS17w/5s=;
        b=QP6YKq4WK5fb1siDsiP1UtTZ4hfQTTWuaFH9AC8MBOIT1CxbiO4HdlyOqIguVQes+9
         MNiZRZamMhwkBKW0xmr6i+3AAh2eCeSxdxHQGjRSrqI4aL9hOU6q9bFDZ56vKHCuLr5Z
         q7Btv5gg281UqBEtj+6zY9fgYhUe3wVTpOa14pmBWbcd4zoCFJE2UdYlV2vA+ZtQ2kXi
         ds82GoqgGsDAOGmh2VWKJJO/2+NfAnAojm6UUPLsmmpyrxwzzScjvWMW/FubtjGJkTp2
         lGzXJ4hCNx5oUr10nngEmMCEmsPg01VorvzAFzglTAXh2NS41qKMjtTVxW+JKPF+haaT
         Xzjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796212701; x=1796817501;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iZN5UfeGSU+l+CJP9b5BXZYraCGlU80JU4yvS17w/5s=;
        b=ewhYaECuBOpNIC7O4YBvf7qlS5nKetw3VEMb3oMIFMwpDUnWjKsFWxAK1wmjzGNI2V
         5+Ys/L5+qeUTN7+4tyeOzGEup+04tfW5vL/VtYDjY2wOBRB/hQ7djJPVdPp00wkrkvKn
         HFlli8rwyd1lGdHqbhdIgAu6KiU7b65YU4Jd7gO6yEb+NDo8IA82dLldygKOEOe5PIMi
         4C748J4kbb9/qccQz3tgoJVBlcMmex1IT/HplvCFmw+aePLGGTKiOQDYVEDl5tJBOimU
         c+B1rQmXVCxxFe4Vai1R8nH9PWK19dk+VqMHpE/Xa/3czQoFv+VV6Y4/A22xbvj+7xjx
         cBsA==
X-Forwarded-Encrypted: i=1; AL+hErHyJ1fn0iEnhQ13fGrJ8D1Oc3iiCVwgnY8Snsk14PH0py938YbtAmT+4axD1pfMKeVL1/i3C39tj0Fveg==@vger.kernel.org
X-Gm-Message-State: APuU4Z8HyKtv1cJrXLIrz91pERl6M2nP8FPYaRLQOhOFaWQjuuYqBJHy
	vAfMS8txJvS5bZWYI/wzr406cXhP/X0I1mAvmYnOhWg5g+5XXHp0qVvqX9AJP/13maDNkbRC1V1
	APraJ8+772nn6cThESxt35z/0Hi75b7mNTwS1wm7WzABA/uMUTO0Z/vFVgYjshqMSIg==
X-Gm-Gg: AZFdTZfdxYJZLDvK82pDJ6geaUW/AkG+qyT7XJiMFVms+IHsQGH3/eg5zkpc9tXBCjA
	Uiewfq1wopH1o7gsuv5hSsVmiRTSJn43fpj1iVl7UuHucYEkB2aZx1/tyyfyZCiti39Se3Tbtot
	wU6jogOUeNulfBB/E+djaQPidREdBcKeo1cqTQfFvHjaASdOTaAsfI1eKgSL916B2+rvBL6OwJ9
	C7Sv+OeX+KSoKIgEi3XdeFyNkiajDr3lyl/31FHJ624bPphLqRetT5X65QBXHyhevSS6yHYJOBz
	fqLw9vYcRLdWXdnbi/tnE0vObhC/uEhEAU0u72CQCpSIhlfSxrxBZQNBDx3rEcsI8Ffez7SlOBJ
	Uwv0C1aGBOncBN/n94xq9l9Upmf3q1yLU/yv6XHn2y4oP0zHFp3/G/MDDgxqS8Bvv+Inh8S9Y1o
	KT
X-Received: by 2002:a05:620a:2708:b0:93e:7944:b869 with SMTP id af79cd13be357-949bab1dacfmr7081068085a.42.1796212700756;
        Wed, 02 Dec 2026 03:58:20 -0800 (PST)
X-Received: by 2002:a05:620a:2708:b0:93e:7944:b869 with SMTP id af79cd13be357-949bab1dacfmr7081064585a.42.1796212700315;
        Wed, 02 Dec 2026 03:58:20 -0800 (PST)
Received: from [192.168.68.120] ([5.133.47.210])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4ab69bf630esm79039228f8f.16.2026.12.02.03.58.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 03:58:19 -0800 (PST)
Message-ID: <9d8474c9-dac5-4a36-8bc9-0b96a606dea1@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 11:58:18 +0000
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
Subject: Re: [PATCH 2/2] soc: qcom: apr: Publish GPR callback before client
 probe
To: Mohit Sharma <mohit.sharma@oss.qualcomm.com>
Cc: Srinivas Kandagatla <srini@kernel.org>,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Mark Brown <broonie@kernel.org>,
        Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>,
        Liam Girdwood <lgirdwood@gmail.com>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261022144130.2443667-1-mohit.sharma@oss.qualcomm.com>
 <20261022144130.2443667-3-mohit.sharma@oss.qualcomm.com>
 <bfd794ab-7c62-4627-9c96-44a8a3bf5d3e@oss.qualcomm.com>
 <20261202115458.3298480-1-mohit.sharma@oss.qualcomm.com>
From: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261202115458.3298480-1-mohit.sharma@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: kLjn5mf__iQMmHc56jocjwVDLkqqVndF
X-Authority-Analysis: v=2.4 cv=TYYDJhQh c=1 sm=1 tr=0 ts=6b1007dd cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=NfNxyCbOeKvCvTY2FrIA:9 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA0NyBTYWx0ZWRfX2uAGZZQxn4ul
 WVdOwMJ6oItSdV/3GEuzW+MtOlP1wP9WNKrRiJd5bqXS0D5sikPq6RCPpQ8cJ9vMALVtMQEN//U
 BwlXeucN4v/rw8LWReLO+Z41BtMakq1wI/xrkHXZgnl5CEZnQJyHT7iKYZokmw+drlst74nPiN0
 xYmXDZlU9pKQrlvCYtpO5CmSw99FD2DBWVnX/7ycSc/tmQiOPFHLO+RohpBHagSQRAaLWkysYGU
 /5UCl3D9rJT6dyr5jxgrVQ8fmAw9GpeQ1dkTUMrS70eDNbU3/L2Tv74wmeJpa1hlsp5q6alzjEk
 mT6Pjl7VaUB+DJRdd5/3yBpWcpYN34V2vXxLUb3r5LoQm5eKKd0LLoo1iQNAunZy9DzU2eAdhgU
 yWbtYLjFj1+nM6LoaRj9weJGP3m5KDM2KWtfHZ2MGOm03/5LQi7NnXPwEmA8+R7AS6F7I7eCCyG
 r9vRX3qf6G3cNYh5rDw==
X-Proofpoint-GUID: kLjn5mf__iQMmHc56jocjwVDLkqqVndF
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA0NyBTYWx0ZWRfX130Mnos9Takc
 3HQSSz9DZnW+rTIBtCN41Tb5clpGqRzF0johJ4mBCNtS5FwZzszxbtv5TziYayD1IFyxpvSusRe
 fcvowbaiuG1TxF7ujkFHLU2a8Yr7DLE=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 impostorscore=0 priorityscore=1501 adultscore=0 malwarescore=0
 phishscore=0 spamscore=0 clxscore=1015 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020047

On 12/2/26 11:54 AM, Mohit Sharma wrote:
> Thanks for reviewing.
> 
> I added the PR_TYPE_GPR checks as a mechanism to keep the legacy APR paths
> unchanged and avoid causing regressions. The GPR RX path dispatches through
> svc->callback, whereas the APR RX path resolves the bound apr_driver and
> invokes adrv->callback() directly. Therefore, only GPR requires early
> publication of svc->callback. The matching check on the failure path only
> undoes the early callback publication performed for GPR.

Please be mindful when you are using AI, this seems to be done by an AI
bot without any context.

--srini

> 
> If removing these checks and using the same callback assignment ordering for
> APR is preferable, I will update this in a new series. Please let me know.
> 
> Thanks,
> Mohit

