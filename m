Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797247404;
	b=cqYj0V922YCcxS5VzDw1RF2GsitEPJXUuX/gsD3JDN/Tw4gmQgynzA8mLHlTRpsHmpgY
	 Ri6wsoNYU0Sh8VaMYp622SqnIlC/Sww25DPnGqdIJq5syA3ufCtWOSRHrUazrKeC2kwX8
	 ozK7BGd+m54HekVzSV9kkSNEnq2EC5m19fSrWPYtbbhV5PfGiYvrMuc5kZE6V7P4qJreP
	 YVk4r0Hiwgzy7R7ysppAPz+txIA9Y2ozMFpPfT01kxUStJhY681Md0i8lK68mzUprKNe+
	 fQBUz2HHh7rLD3ySQ4c7xpcdVyyMMoVwMj9xo/dL305oAx6CrcGqMTHNMYvsU3i0fPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797247404;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=x/0loSfAWr7Ga3btPJ7CY36/rFxxhnuqrlOufcLKbt4=;
	b=jxrfy8fflxhtXvLDKBfX01Mf5SDp8GC30BKNmic9UCT+AUamYfTLD7nu4cwZCPOOIDll
	 u5MXP/nONmruKz/WTwez7rpkoWut3FoYI30xIhpa/sRfuzW7ojOvkSDXMB04dNRf1khl4
	 7g71RcjPojx0BrNLGHFp7v72PRxXlXQeforOQBLrI78cGbMFFxvXY+OKD9paTKwh5syrk
	 hghQ9z+FZRvIo7GyF/ibuYMpMPx4ltqyKXG8v/FqhF3OAqWJs+l80sVu4B0Rbag2r6lsr
	 oP/cS+Z+e/tTkK4algahjy6gE06g+D6ShNcUAn/3K0WypdBijfA/7DxmGzEhbZ615yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DrAtRXrG;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HLtM3M4d;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0F30606A69E
	for <linux-sound@vger.kernel.org>; Mon, 14 Dec 2026 11:23:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0F30606A69E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DrAtRXrG;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HLtM3M4d
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHJqN3345140
	for <linux-sound@vger.kernel.org>; Mon, 14 Dec 2026 11:23:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=x/0loSfAWr7Ga3btPJ7CY36/
	rFxxhnuqrlOufcLKbt4=; b=DrAtRXrGR1rt3HNUXKFQhz9wQTujOXTsLkGZzW0n
	bdVr6/O1SS+OT0qiT4/7J7z1z659xSzTKdHN2L+FWdt/iOo5Iv5b9UCE0w3+6nwp
	/3BoqEXyb7bcYjgWCicn7vQyT9k+jsjE2umAUZrHbXj54/ot4zE+mmU4eUicoJec
	pEEWRyV0Le1W3bzWxz3T7kHgnsUBalhoXGC7FRcPxZOZntxrjA0Dmb7xSLl1ycjJ
	4fcx80AioYrEq5mIirzNvI+p0gC4kzUEZLTfsxfgZqM7aTkwqiMJ40tzHLEO0Y1B
	iaQxVD2x6pF0v7Bzl2XobUtwC3PI1ksQ/JDXMmEHMQrvTQ==
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjf1kr3ub-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Mon, 14 Dec 2026 11:23:22 +0000 (GMT)
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-1b56c696405so342384c88.1
        for <linux-sound@vger.kernel.org>; Mon, 14 Dec 2026 03:23:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797247401; x=1797852201; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=x/0loSfAWr7Ga3btPJ7CY36/rFxxhnuqrlOufcLKbt4=;
        b=HLtM3M4d9U87Sc7AL4OZWZI9RtxO1HaEshd4xSM0lOL75aq2kg2aFgKjMeYTdRzLPD
         B+1xB7vG3gaAQvYXLCXUxAOvOy4KI3r9aj6jj9n1ACy/VY13Ax4PVMl9flNhSwi4xV2I
         SLT5PAWG3BrgpXFSxPxkaARktTR0NQU6T4NHurNiD8YS6JhNTnOz3iD0QVZVK9F2n8Cv
         jS7UgAMNfcARyUwwtfaqpJOb7NiEDL/nSrcNxRJRjTsunTAUP46vSkD8zUU2wfVD7y2k
         ugTDxiDLI+8Dw3YRJTPXsHII0TuEAes0XjA1TRV1PVuZeoXcv7VExuJueORqSi6xlVgf
         TzQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797247401; x=1797852201;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x/0loSfAWr7Ga3btPJ7CY36/rFxxhnuqrlOufcLKbt4=;
        b=Nq4G5IFm7B4ldVdM9X2D2UbFS/A9nxFfbu+7Zqql7X5xWgw5QZ/Ej62HqIxHIt/OcL
         wQeFMKPcC94QkYzbKfD7+aA2I1Fj88kWUViITLrIiPTr8WFkDb7w7DtmEyuNgcRGLEOx
         txmMBBd7V62s1Q7IVfp3qvT3cLzDVNyIBCawnrsPyFToXYHnRLebyPBb2bwbIEMWSx1g
         xs+C3uHk6qpyAZK9Q0GdguwTmZlYTszG7ejYUwpB3EPdjho8Z+I3RhyyhWl/B3A7prrz
         Nl5VKqa3OKO6vXZ0aJThdc0mp3Em6gw1Iw951cFaOR+IuZfL+YGOLpyi942TqRzJA4Q7
         zXKQ==
X-Forwarded-Encrypted: i=1; AL+hErH4TRLTx912abUiP6EQsH4zkyxoObc7UnV7pZQFYK2Q+Dtq+CVKubUWZB8HxBaEY6lcRGesoSpLK2z8BQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z9ktL8b2IKve655HnP2lA1nogpmxi9SelIvKFyyKMPexIhbXqps
	0DmIZeyH6Sl3tjjys9Qf9HRZCAGhubisk0/CRe7p08xTH0v0DwL0E1r0b3yuuFYEer/FDmM7KNo
	JKWD8kNvCSpYwocn8mPXr+0C6rDc1SrRdeJKsytAGE7Sth22HPuCTHpB7nXPgnoTfZg==
X-Gm-Gg: AZFdTZdxArPcLlhbguSPdvweYGnvEftDFTBwuqheNn/LEiTVdu83T9+M/flTjZ3V6Iv
	3HG1Osy4f75O/mcHHuveGZVQb8VF09mA8Y0xFTAWMFZ5/DxUgUOYn5KgopXmC+1fLmAhSP0h9uA
	yHYXt2f35NpNs5YQpqk+NWDTMs76RInoxHB4g6SIZ3ss6MgO6zecjKawwcgJsaC/TnPmide/Lw4
	B13bgj3kD28mrD3KkMA8/A0zZdPzuF0Bnmtkhh/87ntFgY7loefDDt5H+c/IySY/bJLYrJIbHmt
	3jqPPDo7K4AziiWTMpKWtSmu6h0x0a4vOxS1sZpwbj4mN871qItUtatiefJfJV/ba+ddd4V9hWI
	5LTy8eGMiro5uTEgs0qhz3AASIKeCkTySECtMfOMy6dtPM1e2oITjEBLNnMm+nGp2y4OQXnq/tN
	SNWJCynviOjiWHd7Q+YCFzw48JMQ==
X-Received: by 2002:a05:701b:2714:b0:1b5:3aca:8116 with SMTP id a92af1059eb24-1b621bea8efmr5380674c88.33.1797247401294;
        Mon, 14 Dec 2026 03:23:21 -0800 (PST)
X-Received: by 2002:a05:701b:2714:b0:1b5:3aca:8116 with SMTP id a92af1059eb24-1b621bea8efmr5380655c88.33.1797247400762;
        Mon, 14 Dec 2026 03:23:20 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b62b65aac5sm16167709c88.13.2026.12.14.03.23.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 03:23:20 -0800 (PST)
Date: Mon, 14 Dec 2026 19:23:14 +0800
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Cc: Srinivas Kandagatla <srini@kernel.org>, Mark Brown <broonie@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>,
        Takashi Iwai <tiwai@suse.com>,
        Mohit Sharma <mohit.sharma@oss.qualcomm.com>,
        Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>,
        Prasad Kumpatla <prasad.kumpatla@oss.qualcomm.com>,
        linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 0/3] ASoC: qcom: qdsp6: Fix audio after an ADSP restart
Message-ID: <ax_RoqbZw2q3xZCD@QCOM-aGQu4IUr3Y>
References: <20261130075333.43354-1-shengchao.guo@oss.qualcomm.com>
 <52d7d6ab-bb67-48b3-ae13-8805f7ad7442@oss.qualcomm.com>
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <52d7d6ab-bb67-48b3-ae13-8805f7ad7442@oss.qualcomm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA0NSBTYWx0ZWRfX1vrgM6vikdiF
 AoWtmhjO5m/6S41VTasC3oVUmxD6GPAlSGHQSNF1Iqt0sDHemek+OOe3anHl6rR+/cBPsNQwul3
 Izheyc1Qf3Ez3zt83ZlFelOo1vdiObho1beK94bCxJUlqLjLgDglHjFWNwzgoQMqqIJrlSl9Bkl
 VBtoPh3J7Ot6AjUYWcdPhc6CnEuLBWLgKyAzZE/xncSmcVdUXQ08hy38cQtzduH902xuiRFAs7h
 f53eKrikTTcQ3ZpeQ98/PD9mT2o5k3pfsoKjcNPlEe8BAAYDMCieJRKebJnr+Zeva6rkVMWHcw6
 gNFfeSOm+1Nhfmoov8Lff7iB1oeo4VL7YYqxuzYM4fV+kdTmAFVz7Ow4I2zdnh6nOZlxo8AuBmD
 j2j2o6LtJuMJLnsmO1nP5QCzzePt68yHxGwkJUrP3PYRAxJjlkwC3qXSH0zUmWZtt9leK6Cp1Tl
 L5qZ6g2+/died3qVdEQ==
X-Authority-Analysis: v=2.4 cv=VpS2kO2n c=1 sm=1 tr=0 ts=6b1fd1aa cx=c_pps
 a=kVLUcbK0zfr7ocalXnG1qA==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=6zBJhyfXIibcc50BfzkA:9
 a=CjuIK1q_8ugA:10 a=vr4QvYf-bLy2KjpDp97w:22
X-Proofpoint-GUID: IwBg_F2AN_eJRt_6jYOwxR3U_sRAT2dS
X-Proofpoint-ORIG-GUID: IwBg_F2AN_eJRt_6jYOwxR3U_sRAT2dS
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA0NSBTYWx0ZWRfXzn+rzXt/DWxC
 qTDQ15lupT3ewvMLQJaPTYHq3/t6C3+1r1J7hG5f6yS36QkPUWXouIMRUlmA6ftqcJtNhGsMX32
 kM5zGbsZs5kM0uQxvXdo/TpBG5YwCzI=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 impostorscore=0 malwarescore=0 bulkscore=0
 phishscore=0 adultscore=0 lowpriorityscore=0 clxscore=1015 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140045

On Tue, Dec 01, 2026 at 05:34:43PM +0000, Srinivas Kandagatla wrote:
> On 11/30/26 7:53 AM, Shawn Guo wrote:
> > On Qualcomm Nord, audio does not come back after an ADSP restart
> > (echo stop/start > /sys/class/remoteproc/remoteproc0/state). There are
> > two separate problems:
> > 
> Thanks Shawn for the patchset,
> 
> I tried it on my Glymur CRD, i get errors, are you not hitting similar
> errors? Are you using any other patches along with this series?

Sorry, Srini! I should have mentioned it in the cover letter that
the series was tested on Nord with Mohit's series [1]. The patch
1/2 already landed linux-next weeks ago. And 2/2 was superseded by
Lorenzo's version [2] which has just been applied by Bjorn.

Due to that fastrpc on is kinda broken on linux-next, you may need my
fastrpc fixes [3] to test ADSP stop/start on linux-next today.

Shawn

[1] https://lore.kernel.org/all/20261022144130.2443667-1-mohit.sharma@oss.qualcomm.com/
[2] https://lore.kernel.org/all/20261213-apr-gpr-callback-races-v1-0-64cd546c3a65@gmail.com/
[3] https://lore.kernel.org/all/20261213144138.99522-1-shengchao.guo@oss.qualcomm.com/
