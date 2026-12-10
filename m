Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.38.64.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796888366;
	b=cBSiMHsFpakD00/AukQBVe7QWkQT1fmengrYAxnWp//FkQnBjd4HrnX9oEAQW99Z9Xxl
	 G4Zaq02/cTifP6sJnTHDh1vwOCweGT+1MG/wG6B1oRUd50NLaRhPJ897ovZ57C+QhFeEf
	 qOntKyaqPbHVhImEinf3hJ2SQiNBkCu5Bgoke4XOejacnW5nYdIqJgiVruzbOgr/x4muH
	 dKLnCfUAQA6Ut16ghB4XFZu7lKBvTPZC8Xehbi4jpwLN62SD6m9bsXrnKtiDjyy5qzXzZ
	 cY8LVtgexM9MQ5sHb2trpQ9rkprk1Q0Oy5qh/4G4bfT/nyWzBowghPla6LuZAPl/Kcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796888366;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=HiBnwu+eK3vV9cstKOZ4VMrrHW6w7WmswFvZ0ikdV70=;
	b=Bg59CAO8/M7WRWmwit+YcV2LtF1RYpvEE5XvquPxAe4pBZKdA4ZO71yA4zMqIEyboIFp
	 SEq2WXG0ljQKoQH0qWmb4F6MhSysRm+eqMJuCpcJ4CUygg+XlVElvv3HIoaiv5/d34S9M
	 GjDGsuRKxQDJw4UH5RZzGIa8cR/LFbYDuv16xtYrqM5/9HwgBNVRuLix/DiKrEcVqeDOK
	 gne8oekDtmlP5SaAykzxFWZ5tYMFftu9bYUweqH63pDVwYfsT8fGdzg6s4zmEqEnCIKtn
	 BMuJMT7viiONZcDeChmk4NZ7exE61BLkVAqk1xOZcHWAEI9VXqP4ggkwM3cRFgB4vlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.ustc.edu.cn;
	spf=pass smtp.mailfrom=mail.ustc.edu.cn;
	dkim=pass header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=vROSozvn;
	arc=none smtp.remote-ip=202.38.64.46
Received: from ustc.edu.cn (smtp.ustc.edu.cn [202.38.64.46])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0E756606A68B;
	Thu, 10 Dec 2026 07:39:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E756606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=vROSozvn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mail.ustc.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:In-Reply-To:References:Content-Type:
	Content-Transfer-Encoding:MIME-Version; bh=HiBnwu+eK3vV9cstKOZ4V
	MrrHW6w7WmswFvZ0ikdV70=; b=vROSozvnG7rSzhKPFw+Lt4btRsTEIK4qq+dQs
	Der63gMzcqVmqrh9O/6l2lA660GRLdoJGWc3aSXqVmgVYfoPp+iCGDboHwRORqBx
	VmiaApnr+ldOsuCnXsdiIxcbjBkTmqGxABJisiQk1vIyYnpc58tG706ihu+N3z3i
	YX2It8=
Received: from [127.0.1.1] (unknown [114.214.183.134])
	by mailimap2024 (Coremail) with SMTP id 3pYKCgDHUUYYVxprnLtJAQ--.647S2;
	Thu, 10 Dec 2026 15:39:04 +0800 (CST)
From: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
To: Marco Giunta <marco_giunta@outlook.it>
Cc: alsa-devel@alsa-project.org, broonie@kernel.org, conor+dt@kernel.org,
 devicetree@vger.kernel.org, krzk+dt@kernel.org, lgirdwood@gmail.com,
 linux-kernel@vger.kernel.org, linux-sound@vger.kernel.org, perex@perex.cz,
 robh@kernel.org, tiwai@suse.com
Subject: Re: [PATCH v3 2/2] ASoC: codecs: aw88461: add the Awinic AW88461
 speaker amplifier driver
Date: Thu, 10 Dec 2026 15:39:04 +0800
Message-ID: <179688834419.884897.12892276800127849329@mail.ustc.edu.cn>
In-Reply-To: <SN6PR19MB23031A4D5E001CD5AA267EF6FC552@SN6PR19MB2303.namprd19.prod.outlook.com>
References: <20261201060310.2982169-3-xiaqinghuan@mail.ustc.edu.cn> <SN6PR19MB23031A4D5E001CD5AA267EF6FC552@SN6PR19MB2303.namprd19.prod.outlook.com>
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
X-CM-TRANSID:3pYKCgDHUUYYVxprnLtJAQ--.647S2
X-Coremail-Antispam: 1UD129KBjvdXoWruF1fXF1xtw48GryDWFy3Jwb_yoWfZrb_ua
	98AF1Uuw4kJ3yftw15KFs3uFsFga4DAryrC3sIg3Wa9rykt397uF1rKFZYyFyxAw43J3Z3
	Ga4F93yxur4YkjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUIcSsGvfJTRUUUbskYjsxI4VWxJwAYFVCjjxCrM7AC8VAFwI0_Gr0_Xr1l1xkIjI8I
	6I8E6xAIw20EY4v20xvaj40_Wr0E3s1l1IIY67AEw4v_Jr0_Jr4l8cAvFVAK0II2c7xJM2
	8CjxkF64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVW7JVWDJwA2z4x0Y4vE2Ix0
	cI8IcVCY1x0267AKxVW8Jr0_Cr1UM28EF7xvwVC2z280aVAFwI0_GcCE3s1l84ACjcxK6I
	8E87Iv6xkF7I0E14v26rxl6s0DM2AIxVAIcxkEcVAq07x20xvEncxIr21l5I8CrVACY4xI
	64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r126r1DMcIj6I8E87Iv67AKxVWUJVW8Jw
	Am72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IY64vIr41lFIxGxcIEc7CjxVA2Y2ka0xkIwI1l
	c7CjxVAaw2AFwI0_Jw0_GFyl42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr
	1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE
	14v26r1q6r43MIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAIcVC0I7
	IYx2IY6xkF7I0E14v26r4j6F4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E
	87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E14v26r4j6r4UJbIYCTnIWIevJa73Uj
	IFyTuYvjxU7vtCUUUUU
X-CM-SenderInfo: 50ld1x5qjk3t3q6ptxnoox23vfohv3gofq/1tbiARERB2sZ5KQIhAAksc

*** AI-assistance disclosure ***
This reply was prepared with an LLM coding assistant; I reviewed every line and
checked every claim against the tree, and the decisions and any errors are mine.

Both bugs confirmed and fixed: I2SEN is SYSCTRL bit 6 (bit 3 of I2SCTRL1 is
I2SSR's 48 kHz code), and the I2SCTRL1 writes use per-field masks.  Volume is a
typed "PCM Playback Volume" (DECLARE_TLV_DB_MINMAX(-9623, 0), no profile offset,
no magic numbers); "Playback Switch" and profiles wait for an ABI series.
Everything else is in except two: the .h split waits for the profile controls,
and the whitelist is dropped - you are right that there is no source for it.
The trigger work item stays because the sequence sleeps and the trigger is
callable in atomic context; I will test whether DAPM alone locks the PLL, then
move it or say why not.  Rates/formats/TDM/CCO_MUX follow as the next series.

---
Regards,
Qianhui Xu

