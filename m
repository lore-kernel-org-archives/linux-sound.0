Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.38.64.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797035840;
	b=YUeBAkZ3jw+hXNMvGyl4+u2UoW4PTn21ZTxTSYsB6Pm5JzlWkqZuFhlsRGFp43mXeq5E
	 uTNuP/oQHtKSDGz2HNyh8ApxsSpjg8K2D+XUDhfN/nT5TfH7KMDFT+k2tqRBZ0Rpy+Pa5
	 ydyYvuR9Odl0XjVonmXns+fIUeDWjRwSY4xkFNtxCLAXisC/Xj18CzSCU3fCuqS+yZcK0
	 pkxaKCqBpKaz5fVFNDRgxkZ4goR4p6bv2g5rAA9M33ORFBYbozfQn8ICvm76LvdVpVFYa
	 ebCkyq3Tf6kIq1MqcJ+U9gZK/sYJqGJGUB+Plf/VOapRw9XSA5zedNrsICQlldeWXgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797035840;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=TpSLwvnV9IfMqEAXpEHMHr5SzfEtN1p6J40fU7DEXbA=;
	b=X7EKQqPOdDAOFp5Ua9X7pbRSQnKKIsfFDFC0J2CJX/wqQHvi/ktPcsR13xS9y1v/vSbD
	 d+jOptlMQofMVysaALf1wBhuVDQFLmeEDTqorC+26yn9gM1CFTAmLUkuH9+eVSxS8r6kn
	 AR045RxQZQP08AafArFNYBo9rGXaUqdCW8hULyjYvSDokKs7xS3a9IRgOIbvHziXVlb3n
	 VCyWX6Q/elXX6qYx5PHp/H/lwscQB8O5X5dW+eUbXPRy3nmKEzU2mT2ggJ+3TNyCkrGas
	 a/TI7hpg7e4ZTbaLA3PXkA6qvVmBQS/wy7P+cPA8DK7EA+CJtn/aBNofQMeMPKbYTqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.ustc.edu.cn;
	spf=pass smtp.mailfrom=mail.ustc.edu.cn;
	dkim=pass header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=nbrCCEBx;
	arc=none smtp.remote-ip=202.38.64.46
Received: from ustc.edu.cn (smtp.ustc.edu.cn [202.38.64.46])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7CC02606A31A;
	Sat, 12 Dec 2026 00:37:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7CC02606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=nbrCCEBx
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mail.ustc.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	MIME-Version; bh=TpSLwvnV9IfMqEAXpEHMHr5SzfEtN1p6J40fU7DEXbA=;
	b=nbrCCEBxohfXghecp9jt6BhWGyOb2sRyixgK0YxtwaIJcUNaE0cwtJ/Yu1MWMX
	5/YqcWDm9NlG3y4b07CX1sDAiPBqGW7kfTEjWN5u3LIx2rCV1k/a4loi8SV6PEJj
	BC4lUllLkj7Zohak7fIY7OpQ2lPkfs1W+NTQkrXGjwf7c=
Received: from [127.0.1.1] (unknown [114.214.176.8])
	by mailimap2024 (Coremail) with SMTP id 3pYKCgBX4kY5lxxrXsJUAQ--.5947S2;
	Sat, 12 Dec 2026 08:37:13 +0800 (CST)
From: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
To: Marco Giunta <marco_giunta@outlook.it>
Cc: Mark Brown <broonie@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, linux-sound@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/10] ASoC: aw88461: fixes and cleanups on top of the
 applied series
Date: Sat, 12 Dec 2026 08:37:13 +0800
Message-ID: <179703583346.2569142.3381923611816641105@mail.ustc.edu.cn>
In-Reply-To: <SN6PR19MB23032A37439C9DC2310C9F00FC532@SN6PR19MB2303.namprd19.prod.outlook.com>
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
X-CM-TRANSID:3pYKCgBX4kY5lxxrXsJUAQ--.5947S2
X-Coremail-Antispam: 1UD129KBjvJXoWxXrWDAryktw1fZw45Xw15twb_yoW5Cry7pF
	Waq3Z5Kr1vkay8Cr4kur48Ja4Fkw4ftFW7uryUGryUCan8Ww1fArWSga98Aa9rCrsYg3WY
	vr4UW398CFs0vaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUkab7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_JFI_Gr1l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVW8Jr0_Cr1UM28EF7xvwV
	C2z280aVCY1x0267AKxVW8Jr0_Cr1UM2AIxVAIcxkEcVAq07x20xvEncxIr21l5I8CrVAC
	Y4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1j6r18McIj6I8E87Iv67AKxVWUJV
	W8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IY64vIr41lc7CjxVAaw2AFwI0_Jw0_GFyl
	42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJV
	WUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r1q6r43MIIYrxkI7VAK
	I48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r1j6r
	4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42IY
	6I8E87Iv6xkF7I0E14v26r1j6r4UYxBIdaVFxhVjvjDU0xZFpf9x07betCcUUUUU=
X-CM-SenderInfo: 50ld1x5qjk3t3q6ptxnoox23vfohv3gofq/1tbiARESB2sbNiR8ZABcsj

Hi Marco,

You are right on the substance and on the process, and I am not going to
argue either.  Let me answer point by point, since several of them are
things I can show rather than promise.

Cc: the recipient list was built from the MAINTAINERS entry for the ASoC
QCom drivers, and nobody added the people already in the thread.  That is
my mistake, not a tool's.  The v2 send script now carries a static check
that every human address seen in the previous thread appears in To/Cc.

DVDD: confirmed in the source, and you are right that it breaks probes.
_devm_regulator_get_enable() returns PTR_ERR() directly, so the _optional
variant yields -ENODEV when the supply is absent, and patch 1 had just
made dvdd-supply optional for aw88461.  There will be no -ENODEV branch:
the non-optional devm_regulator_get_enable() gives a dummy regulator when
DT does not describe the rail, which is the assumption you described.

I2SEN: I ran the test you asked for, on the board, with the driver that
is in the tree (no follow-up patches applied), by reading/writing the
codec registers through /dev/i2c-9.  Points that matter:

- The profile does set SYSCTRL.I2SEN at probe: idle SYSCTRL reads 0xd343,
  i.e. PWDN=1, AMPPD=1, I2SEN=1.  The driver never touches that bit.
- With I2SEN cleared before a start, the PLL still locks: SYSST reads
  0x0211 (PLL_LOCK bits 0 and 4, BOOST_READY bit 9) and bit 5 (NOCLKS)
  stays clear, including while the lock poll runs.
- SYSST bit 8 (SWITCHING) only rises once I2SEN is set again, so the bit
  does gate the audio path, it just does not gate the PLL reference.

So the silent-second-playback failure does not reproduce here, but your
conclusion is still the better one: there is no benefit in toggling the
module, and the other Awinic drivers leave it to the profile.  v2 drops
every I2SEN write.  What remains of that patch is the I2SCTRL1 part,
which is a real bug: hw_params() and recover() wrote GENMASK(9, 0), so
they clobbered I2SMD and overwrote I2SSR, and the I2SEN define pointed at
bit 3 of the wrong register.

FW_LOADER: patch 4 goes away; select FW_LOADER stays.

Fixes: added where a commit in the tree is being fixed
(e316e097ee60 for the codec, 2f1e8c7f7cd3 for the binding).  The commits
that only reword or tidy code get no tag.

Comments and macros: the redundant comments are gone, and the delays
become one enum like aw88261 instead of a macro per delay.

Lumping: agreed.  The series gets split - the fixes first, the cleanups
afterwards - and patch 3 becomes three patches (optional RSTN, default
ACF name, DVDD) as you asked.

Timing: v2 will not be posted before 2026-12-18, and it will not be
posted until I have run it on the board.  The cover letter will say what
was run, on which board, and the register readings that back it.

I understand why you cannot tell whether a human is on this end.  The
answer has to be the patches and the test numbers, not another apology,
so that is what the next version will be.

Thanks,
Qianhui

(AI-assisted; I reviewed the code and the measurements, and the decision
to post is mine.)

