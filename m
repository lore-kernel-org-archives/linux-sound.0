Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.38.64.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796888362;
	b=v39gpLZXU1a5pwonsgX2F+vBTNRDtq1jH3NLWNmP7URDW336PDWY6t0QQpeLrzmEgErb
	 JA2sZZY39ODx+dXYI4HF4P8r1KPt4SPqm0dB///2muN9obCI4/gyXi4ijUL83WM4KIonY
	 JbxdwP2qJXHyxPizRu86a+YkWzS0h8awIF0tTglGT8AlQgl5jR/EsFSwBNrLd9J6FPT6I
	 mCQ6tnEt1Hi3A7n7et0L2kJCUrRYE2ozgdo+pG+EaiPElvwONZv3tVDsheE6NBe/0+Tny
	 cXviYdpz9GjDrz7Hy4BShV2hnmcjXRhaTBhupgwzXW0WOMMSS2cXALmkpd8MQhbRoyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796888362;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=uipQDP8omIAI9OG1BMzGaTsTF+N0ROfFkFhHSXTGSYI=;
	b=Nh0pR+JdQH2XDvXzHnmWXJdUz1AHXbXugvTBxvTU0cGqJqgPpfJImRIQbbHOvh2q15uW
	 DTZzo3FoyGNvBZIkaEICUIcPfmv3MC1vPwJDAdIBtFkaLI9jwub0RJSuB+njoDFifk3ht
	 VpkrDxR3iDqvxC7vHRX40HziuXrSEr7tz3W1Wf6qqIqI6N2GB22hW3hOock6M17HR4WWE
	 ubZGM1+Q1EUdrl/NAVExmOhYYKCCi6d1d5QA42UPFtUSoNuzWqXBTRwOuNxmOq9Sz9Lkq
	 o3H5kfi1/LCymrhxv6gNWNM3P0yqM4ey3YHzYWyxbI376OIvQNp9s1tBWGgwgYfK3Qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.ustc.edu.cn;
	spf=pass smtp.mailfrom=mail.ustc.edu.cn;
	dkim=pass header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=JwataPKu;
	arc=none smtp.remote-ip=202.38.64.46
Received: from ustc.edu.cn (smtp.ustc.edu.cn [202.38.64.46])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 80CE2606A31A;
	Thu, 10 Dec 2026 07:39:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80CE2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=JwataPKu
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mail.ustc.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:In-Reply-To:References:Content-Type:
	Content-Transfer-Encoding:MIME-Version; bh=uipQDP8omIAI9OG1BMzGa
	TsTF+N0ROfFkFhHSXTGSYI=; b=JwataPKuZZgiDUcLIoe3s16UOcN1lTy9qmMTa
	xYDmkVbX8TSTtQ715Qb4n9QacnRPnwXmnqZ3Lvau+2iOBPL0swbBY6WWaGvBvFAY
	VCTqhuAghR7O8C2v2cVCXmhkMmTnSaWe+fjivLJcEW7FQE3HoG2tB5BlTogPCNh+
	6IMo0w=
Received: from [127.0.1.1] (unknown [114.214.183.134])
	by mailimap2024 (Coremail) with SMTP id 3pYKCgA3uz8NVxprHLtJAQ--.3711S2;
	Thu, 10 Dec 2026 15:38:53 +0800 (CST)
From: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
To: Marco Giunta <marco_giunta@outlook.it>
Cc: alsa-devel@alsa-project.org, broonie@kernel.org, conor+dt@kernel.org,
 devicetree@vger.kernel.org, krzk+dt@kernel.org, lgirdwood@gmail.com,
 linux-kernel@vger.kernel.org, linux-sound@vger.kernel.org, perex@perex.cz,
 robh@kernel.org, tiwai@suse.com
Subject:
 Re: [PATCH v3 0/2] ASoC: aw88461: add the Awinic AW88461 speaker amplifier
Date: Thu, 10 Dec 2026 15:38:53 +0800
Message-ID: <179688833352.884616.17789967785359407865@mail.ustc.edu.cn>
In-Reply-To: <SN6PR19MB23034C28CA28448103776330FC552@SN6PR19MB2303.namprd19.prod.outlook.com>
References: <20261201060310.2982169-1-xiaqinghuan@mail.ustc.edu.cn> <SN6PR19MB23034C28CA28448103776330FC552@SN6PR19MB2303.namprd19.prod.outlook.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:3pYKCgA3uz8NVxprHLtJAQ--.3711S2
X-Coremail-Antispam: 1UD129KBjvdXoWruF1fXF1xtw48GryDWFy3Jwb_yoW3Krb_u3
	ykCr109w1qvrWIq3s8WrsFvrsIgrWUXa4rAr98WrsI9ryUXFWDXF95tr9YvFn7Wws8JFnY
	93Wktw1ruw1j9jkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUIcSsGvfJTRUUUbsxYjsxI4VWxJwAYFVCjjxCrM7AC8VAFwI0_Gr0_Xr1l1xkIjI8I
	6I8E6xAIw20EY4v20xvaj40_Wr0E3s1l1IIY67AEw4v_Jr0_Jr4l8cAvFVAK0II2c7xJM2
	8CjxkF64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVW7JVWDJwA2z4x0Y4vE2Ix0
	cI8IcVCY1x0267AKxVWxJVW8Jr1l84ACjcxK6I8E87Iv67AKxVW0oVCq3wA2z4x0Y4vEx4
	A2jsIEc7CjxVAFwI0_GcCE3s1le2I262IYc4CY6c8Ij28IcVAaY2xG8wAqx4xG64xvF2IE
	w4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_JF0_Jw1lYx0Ex4A2jsIE14v26r1j6r4UMc
	vjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvEwIxGrwACI402YVCY1x02628vn2kIc2xKxwCY
	1x0262kKe7AKxVWUtVW8ZwCF04k20xvY0x0EwIxGrwCFx2IqxVCFs4IE7xkEbVWUJVW8Jw
	C20s026c02F40E14v26r1j6r18MI8I3I0E7480Y4vE14v26r106r1rMI8E67AF67kF1VAF
	wI0_Jw0_GFylIxkGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVWUJVWUCwCI42IY6xIIjx
	v20xvEc7CjxVAFwI0_Gr0_Cr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2
	jsIE14v26r1j6r4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr0_Gr1UYxBIdaVFxhVjvjDU0x
	ZFpf9x07jbVyxUUUUU=
X-CM-SenderInfo: 50ld1x5qjk3t3q6ptxnoox23vfohv3gofq/1tbiARERB2sZ5KQIhAAisa

*** AI-assistance disclosure ***
This reply was prepared with an LLM coding assistant; I reviewed every line and
checked every claim against the tree, and the decisions and any errors are mine.

Mark applied the series already, so these are increments on top, not a v4.
Both bugs are fixed first: I2SEN is SYSCTRL bit 6 (bit 3 of I2SCTRL1 is I2SSR's
48 kHz code, hence the coincidence), and hw_params()/recover() no longer write
GENMASK(9, 0) of I2SCTRL1.
The rest is binding fixes, the mixer ABI, readability, and the two items that
need hardware time - details in the replies to the other two mails.  Full
rates/formats/TDM, CCO_MUX and profile controls follow as one series on top.
You are right about the cadence: nothing is resent on sashiko feedback alone from
now on; the next version waits for a human.

---
Regards,
Qianhui Xu

