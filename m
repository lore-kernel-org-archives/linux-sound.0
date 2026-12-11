Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.38.64.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796964115;
	b=B0eXV7oPZxFFhMOs5anw3mdTjCXwBKkrbj23LsnVYvNam3R+Bnb0x8jkdDLuCfd0VeQq
	 5ZGb0Sq8s8tg2Ojw6WrejslQCT/Y5FnqRe/shBgumSHrQ0yMRfY3Ch/bz63JK9CWo8gHz
	 TvmVJkc7vGQU5S+8LFmV+CMalhvZFLAFDA++cjYyO4rhKjW6ru8+w42e0w0tNLrvcFIvY
	 vlb1eLObyfMA+OR+ggsfAp6ly07cf2zqXRnD+UxPe7oM3JnkMgap4jUmNZXYsMn4yas54
	 jL4lnRa2WQMg86sRFDusAeLbQcWN6Imibe+catLVIbRUjt0EqQtDrKkZp8HXJdebr2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796964115;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=jY9jOTk61nxiXPakkp0krQOWkiJnjijuSmPNvPUvDa4=;
	b=ws8pxLYiZioXqgjqP4zrsugYMV/KSuyjcVnzbzCK44biv+VK5sefxuEyKfLebWAWxuAy
	 KdYBts8GMleqXS645sItDBZy5dGiPpBYLY/9kCPb+BKHQnD+auK0Y6r+Am4FE5HLiaMI7
	 Lk96rc+W1gBVhSab8QKJjabRR+gm8Fp11UmjgH/p3IW9HC+5gheul/ZWgEjhCqHpTGPZX
	 idMRv5OsGB1vlxyCyVGSsA3nVyoBiUiOk1+ANfADpkvUNf/QE/Jl1WfTdYPtTNGb9+8Xn
	 FjQb+GL9QtuaaEXuSjeGCZ1Y7kkUMzp4uOfYLSlZzK0Xa2NM3i9E7LVCmYecJIJQYoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.ustc.edu.cn;
	spf=pass smtp.mailfrom=mail.ustc.edu.cn;
	dkim=pass header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b="p/t5hZfv";
	arc=none smtp.remote-ip=202.38.64.46
Received: from ustc.edu.cn (smtp.ustc.edu.cn [202.38.64.46])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D3FCC606A31A;
	Fri, 11 Dec 2026 04:41:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3FCC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=p/t5hZfv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mail.ustc.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:In-Reply-To:References:Content-Type:
	Content-Transfer-Encoding:MIME-Version; bh=jY9jOTk61nxiXPakkp0kr
	QOWkiJnjijuSmPNvPUvDa4=; b=p/t5hZfvfPHRr9ri3NT4Wzg6H9F90VOkuWC/q
	jZU88St0evtUOuNRf9Gcpeg80XpZexWUjCuGgXPNrffaSvMSqhVqe/4N3nnGqbf6
	qn7L5LbK4KQswpWDHqfimz5iodyxHfXa8k156WsfN5ud6jibGzmXBnn8hXRiI2na
	Z3qpVA=
Received: from [127.0.1.1] (unknown [114.214.195.61])
	by mailimap2024 (Coremail) with SMTP id 3pYKCgC3Ki8KfxtrI8lPAQ--.3557S2;
	Fri, 11 Dec 2026 12:41:46 +0800 (CST)
From: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
To: broonie@kernel.org
Cc: lgirdwood@gmail.com, robh@kernel.org, krzk+dt@kernel.org,
 conor+dt@kernel.org, perex@perex.cz, tiwai@suse.com,
 linux-sound@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH 03/10] ASoC: codecs: aw88461: support boards without RSTN
 and a default image
Date: Fri, 11 Dec 2026 12:41:45 +0800
Message-ID: <179696410588.459718.3963701854686135588@mail.ustc.edu.cn>
In-Reply-To: <20261211035836.2233433-4-xiaqinghuan@mail.ustc.edu.cn>
References: <20261211035836.2233433-1-xiaqinghuan@mail.ustc.edu.cn>
 <20261211035836.2233433-4-xiaqinghuan@mail.ustc.edu.cn>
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
X-CM-TRANSID:3pYKCgC3Ki8KfxtrI8lPAQ--.3557S2
X-Coremail-Antispam: 1UD129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UjIYCTnIWjp_UUUYl7k0a2IF6FyUM7kC6x804xWl14x267AK
	xVW8JVW5JwAFc2x0x2IEx4CE42xK8VAvwI8IcIk0rVWrJVCq3wAFIxvE14AKwVWUJVWUGw
	A2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjxv20xvE14v26ryj
	6F1UM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26F4j6r4UJwA2z4x0Y4vEx4A2jsIE14v26r
	xl6s0DM28EF7xvwVC2z280aVCY1x0267AKxVW0oVCq3wAS0I0E0xvYzxvE52x082IY62kv
	0487Mc02F40EFcxC0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUGVWUXwAv7VC2z2
	80aVAFwI0_Jr0_Gr1lOx8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcVAKI48JM4IIrI8v6xkF
	7I0E8cxan2IY04v7MxkIecxEwVAFwVW8XwCF04k20xvY0x0EwIxGrwCF54CYxVCY1x0262
	kKe7AKxVWUtVW8ZwCFx2IqxVCFs4IE7xkEbVWUJVW8JwC20s026c02F40E14v26r1j6r18
	MI8I3I0E7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI0_Jw0_GFylIxkGc2Ij64vIr4
	1lIxAIcVC0I7IYx2IY67AKxVWUJVWUCwCI42IY6xIIjxv20xvEc7CjxVAFwI0_Jr0_Gr1l
	IxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v26r4j6F4UMIIF0xvEx4
	A2jsIEc7CjxVAFwI0_Gr1j6F4UJbIYCTnIWIevJa73UjIFyTuYvjxUc9YFDUUUU
X-CM-SenderInfo: 50ld1x5qjk3t3q6ptxnoox23vfohv3gofq/1tbiARERB2sbNiQAUgBXsh

This one is wrong and should be dropped. devm_regulator_get_enable_optional()
returns -ENODEV when the supply is absent, so probe fails on exactly the boards
this patch claims to support; I checked that path in drivers/regulator/devres.c
and drivers/regulator/core.c after the automated review pointed at it.

A replacement will use devm_regulator_get_enable() instead, since DVDD is always
present on this part, and will keep the RSTN handling. Sorry for the noise.

This mail was drafted with an AI assistant; I verified the -ENODEV return path
against the sources above and the patch as sent.

