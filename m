Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.38.64.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796955124;
	b=rsDRZOEllL1ydoc0gwXRdgXAZaSb92dPrmA2iSYvDCNRZKOzRPc2eVoF8AbhrNo3BPxl
	 Oik9QoZkkq2SZ6gwGWlHjM+9PpWbBB40USYT55m+E8/TlKXAX+NtC1AmzengjRrBt7Y/S
	 V1abVWYoKC3UuvM49Qp2xm4yQFUX18TeaJ4NY/IOue5xGBK+A3vOaaq9BRErYmV/gWd2t
	 IpkDO0sQlE5zjhFD9EL+XJvKNI4JeejlW4ltlC6i6GWc83O7UBGfw2TRNKjtXXy41i626
	 lZ1l0wQEbe/FcJqAwqkh9XaQtlgnn+kG08FB95NY7X2JvfcpQmZBkjZ5sWTezEkfxiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796955124;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=3MfySlyVTGUAxmh2hOTf1cBalHJYzW3mXxhUfFJRPuk=;
	b=U+F4r45V9ew33TuQNTEQMnW/gIA82/2S3epCdTA+2E2Nt9y9L28d3bwpdLxUdB6j/Twh
	 yq30bWTqkJls1lHzQqZdZgzQvpC2iE5g+0D07p8RPJvaPSDAlT6FvKLayFh++PlafSasr
	 Jqmm0Pu8ukKXo7SxeakhUaRsR/wLf8pRYQhyRWx5LDUkwufZpXZi7k5Ax6UaO39yXk7xA
	 v++tYbCRO33uifg1KUrV4mIB6h7Vn4ianYN4K0rrqYdqLULN7dB1GUfT989S2Glzwfy/s
	 ZCEDrRgZBdJfmHgZYtUqPJky2mWipFVLX8aAGkwY5BhsXqUW+WhYDhaFqZkAx3mp5nA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.ustc.edu.cn;
	spf=pass smtp.mailfrom=mail.ustc.edu.cn;
	dkim=pass header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=V9+9t+7z;
	arc=none smtp.remote-ip=202.38.64.46
Received: from ustc.edu.cn (smtp.ustc.edu.cn [202.38.64.46])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 81A33606A32E;
	Fri, 11 Dec 2026 02:12:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81A33606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=V9+9t+7z
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mail.ustc.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:In-Reply-To:References:Content-Type:
	Content-Transfer-Encoding:MIME-Version; bh=3MfySlyVTGUAxmh2hOTf1
	cBalHJYzW3mXxhUfFJRPuk=; b=V9+9t+7zmF0CkGnjF2jjS+K30Xm1NKmWrh6Bk
	ADjxjhTx9Ix1aY7QIZhAiLw6ZNi7sgMs6lWu8Y/iMnbA17+F7tSPHOcXUFig00LE
	AUf4iG6d0KEGENe23sxz0qwzVMvmsI5VitWZgk5e3I/NWiPvKDxp8lNal+d0fsUA
	HSfL+g=
Received: from [127.0.1.1] (unknown [114.214.195.61])
	by mailimap2024 (Coremail) with SMTP id 3pYKCgC3NTrhWxtrGhJPAQ--.1920S2;
	Fri, 11 Dec 2026 10:11:45 +0800 (CST)
From: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
To: Marco Giunta <marco_giunta@outlook.it>
Cc: alsa-devel@alsa-project.org, broonie@kernel.org, conor+dt@kernel.org,
 devicetree@vger.kernel.org, krzk+dt@kernel.org, lgirdwood@gmail.com,
 linux-kernel@vger.kernel.org, linux-sound@vger.kernel.org, perex@perex.cz,
 robh@kernel.org, tiwai@suse.com
Subject: Re: [PATCH v3 2/2] ASoC: codecs: aw88461: add the Awinic AW88461
 speaker amplifier driver
Date: Fri, 11 Dec 2026 10:11:45 +0800
Message-ID: <179695510556.1881577.3724102046040951580@mail.ustc.edu.cn>
In-Reply-To: <SN6PR19MB230366BD51EE222BE992EB45FC542@SN6PR19MB2303.namprd19.prod.outlook.com>
References: <179688834419.884897.12892276800127849329@mail.ustc.edu.cn> <SN6PR19MB2303BE70EF56956DF8D4BC70FC542@SN6PR19MB2303.namprd19.prod.outlook.com>
 <730ae763.93068.1a25fb7e213.Coremail.xiaqinghuan@mail.ustc.edu.cn> <SN6PR19MB230366BD51EE222BE992EB45FC542@SN6PR19MB2303.namprd19.prod.outlook.com>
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
X-CM-TRANSID:3pYKCgC3NTrhWxtrGhJPAQ--.1920S2
X-Coremail-Antispam: 1UD129KBjvJXoW7WFW8CF47Kw1DurW5tF43Wrg_yoW8Jw4Dp3
	98tF9xAws09r95Zw4Yvr18X34fAr4UJFsxWrsrJ347Aa45ZayxCF4rKF4Yya4UJrsYgw4a
	kFs8KrW5GFsIqaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUU9qb7Iv0xC_tr1lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_tr0E3s1l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Gr1j6F4UJwA2z4x0Y4vEx4A2jsIE14v26F4UJVW0owA2z4x0Y4
	vEx4A2jsIEc7CjxVAFwI0_GcCE3s1le2I262IYc4CY6c8Ij28IcVAaY2xG8wAqx4xG64xv
	F2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_Jr0_Jr4lYx0Ex4A2jsIE14v26r1j6r
	4UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvEwIxGrwACI402YVCY1x02628vn2kIc2xK
	xwCY1x0262kKe7AKxVWUtVW8ZwCY02Avz4vE14v_Gr1l42xK82IYc2Ij64vIr41l4I8I3I
	0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWU
	GVWUWwC2zVAF1VAY17CE14v26r1q6r43MIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI
	0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r4j6F4UMIIF0xvE42xK8VAvwI8IcIk0
	rVWUJVWUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E14v26r4j6r
	4UJbIYCTnIWIevJa73UjIFyTuYvjxU2IzuDUUUU
X-CM-SenderInfo: 50ld1x5qjk3t3q6ptxnoox23vfohv3gofq/1tbiARERB2sbNiQAUgAysE

> commit 8b9cb258abf6 ("ASoC: codecs: aw88261: complete the start at trigger time")

The split there is at the PLL lock check: PWDN, the I2S/PLL setup and the boost
stay in DAPM; the lock check, AMPPD, the SYSST check and the unmute move to a
trigger-time unmute through .mute_stream.

aw88461 gets that ordering from the other side. .trigger only sets running
(aw88461.c:479) and aw88461_start() runs from the work item only when
aw88461_active() sees DAPM powered and running set (aw88461.c:274, 583), so the
lock poll at aw88461.c:296 cannot run before the trigger either. What is missing
here is only the pre-clock part left in DAPM; all of it runs in the work item,
which keeps an atomic PCM working since .trigger does no I2C.

Whether this board powers DAPM up without a trigger is not answerable from the
code, and there is no playback regression on this driver yet, only probe. I will
test that path and send the result, or an incremental patch with the same split.

Two items from your earlier mail: dvdd through devm_regulator_get_enable()
(aw88461.c:641, as aw88261), and aw88461_hw_reset() returning early when RSTN is
absent (aw88461.c:110).

This reply was drafted with an AI assistant; I checked the aw88261 split against
the v2 patch text, and the line numbers against sound/soc/codecs/aw88461.c.

