Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.6.4.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798818544;
	b=KSJHSxBB5zgekFc3ulMsrJqeqY8T3HnoL0M0yhWTEzqV3F8qHXtRH1y6uNbVJPIE6jh9
	 1Sj3aV3hAE6MAR/l+EaKy+LQJO+aRv04byt1YvI0CppdiI20XsZ57uTGFeymISgP4YhDX
	 IARdNYCTfH6RCt8EgqkYaJ4jzgfR4n6luxR4by0zf8GHp53mWyMSrRV541W0R0HMC1seZ
	 gY5SapXeYMcFyYUkXUiusqI7l+JViaO4S74XDoBDrWuRgAnzroCqBbwcl/+IZjRDeNWtc
	 sVqklWe+Waofzb9UsVj3fPZAd0O1c7M6aWmLwnTD5tNhK1ZcjCpNYk5bAjG66sU8GtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798818544;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=46h7Dd/bvEdVyaaeBt1xGJ5TeLTiggaVjdM840rsnA4=;
	b=2CFG48jRgqGf9GnyMvpqLuHic9j9kTXh/ET73tRX7FppvflDPKydXX7oHsBYKr4Tk+gN
	 7dec5oB2n3iQ/LdrNBGU0e99B8XDgGQFI89Usr6dCLSF7GdIhsBjPw8/08BNdQXyNfzcs
	 m5xVFz74N1RC7owaIKDVkXE374hZOVvqspPACz1773VrJIq4O/QFbcrIGp1KFkd1GLJt3
	 mSBVgBdUdPMXIdQ8q982cTvuBfRSlkiORdzcY0IBEpUz2mI7cuLj6U/EDGdrfushBZMTT
	 kPcxKAXL5Bk1kY+gqo41SDAb0X8kPqatqUKomV/5/LX2uJBOPITZTUEykgvHCv50IPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mails.tsinghua.edu.cn;
	spf=pass smtp.mailfrom=mails.tsinghua.edu.cn;
	dkim=pass header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b=NYQjWoz9;
	arc=none smtp.remote-ip=101.6.4.71
Received: from tsinghua.edu.cn (smtp47.tsinghua.edu.cn [101.6.4.71])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 37C1E606A31F;
	Fri,  1 Jan 2027 15:49:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37C1E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mails.tsinghua.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mails.tsinghua.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b=NYQjWoz9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mails.tsinghua.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:
	Date:Message-ID:MIME-Version:Content-Type:
	Content-Transfer-Encoding; bh=46h7Dd/bvEdVyaaeBt1xGJ5TeLTiggaVjd
	M840rsnA4=; b=NYQjWoz9k4fcgQrAq5QiPH470tegbrZHJ4HgPbIRxNBUDunq70
	AvumKuqk9C4sMgID2Wy1p7L20g9ycAf8jPbBFV3U3f9k52axg8BouvTurLmWqpiz
	6mS2+/CYz92InB4VPi4dc5knvjRNHuFz3F88U3UruQ/i/z1BAYGeq8NwE=
Received: from localhost.localdomain (unknown [59.66.217.214])
	by web1 (Coremail) with UTF8SMTPA id yAQGZQD3fLjlyjdrxW1kAA--.62892S2;
	Fri, 01 Jan 2027 23:48:53 +0800 (CST)
From: Pei Wang <wang-p23@mails.tsinghua.edu.cn>
To: Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>
Cc: Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	John Hsu <KCHSU0@nuvoton.com>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [BUG] ASoC: nau8825: card->dapm_mutex deadlock between nau8825_set_bias_level() and nau8825_xtalk_work()
Date: Fri,  1 Jan 2027 23:48:52 +0800
Message-ID: <20270101154852.6314-1-wang-p23@mails.tsinghua.edu.cn>
X-Mailer: git-send-email 2.54.0
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:yAQGZQD3fLjlyjdrxW1kAA--.62892S2
X-Coremail-Antispam: 1UD129KBjvJXoW7WFy5ZFWfGr48ZFW5KFWUXFb_yoW8tw1kpF
	93W3y2ka18Jw4Fvr1qqr4xJFyDWrW8Kan8XFn8Gr93JF43Z3WIkFn0yr9YvFWUur9rAr9r
	Xr4UXrWjkFWUAa7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUU9mb7Iv0xC_KF4lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Ar0_tr1l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Gr1j6F4UJwA2z4x0Y4vEx4A2jsIE14v26rxl6s0DM28EF7xvwV
	C2z280aVCY1x0267AKxVW0oVCq3wAac4AC62xK8xCEY4vEwIxC4wAS0I0E0xvYzxvE52x0
	82IY62kv0487Mc02F40EFcxC0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUtVWrXw
	Av7VC2z280aVAFwI0_Gr0_Cr1lOx8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcxkI7VAKI48J
	MxkF7I0En4kS14v26r126r1DMxkIecxEwVAFwVW5WwCF04k20xvY0x0EwIxGrwCFx2IqxV
	CFs4IE7xkEbVWUJVW8JwC20s026c02F40E14v26r1j6r18MI8I3I0E7480Y4vE14v26r10
	6r1rMI8E67AF67kF1VAFwI0_JF0_Jw1lIxkGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxV
	W8JVW5JwCI42IY6xIIjxv20xvEc7CjxVAFwI0_Gr1j6F4UJwCI42IY6xAIw20EY4v20xva
	j40_Jr0_JF4lIxAIcVC2z280aVAFwI0_Gr0_Cr1lIxAIcVC2z280aVCY1x0267AKxVW8Jr
	0_Cr1UYxBIdaVFxhVjvjDU0xZFpf9x07j3txhUUUUU=
X-CM-SenderInfo: 5zdqwgrsstqzpdlo2hxwvl0wxkxdhvlgxou0/1tbiAQETCWs204CAZQADsy

Hi maintainers,

A static concurrency/deadlock analysis tool flagged a potential AB-BA
deadlock in sound/soc/codecs/nau8825.c (inspected on mainline commit
ec4bfec84a86), which we confirmed by manual inspection and reproduced in
QEMU. Because breaking the cycle changes jack-event deferral and
cancellation semantics across bias transitions, jack eject/re-insert,
and suspend, we are reporting the issue first for your advice.

Root Cause & Locking Cycle
--------------------------
ASoC DAPM holds card->dapm_mutex when invoking component
.set_bias_level callbacks. Since commit b50455fab459 ("ASoC: nau8825:
cross talk suppression measurement function"), transitioning to
SND_SOC_BIAS_OFF in nau8825_set_bias_level() calls
nau8825_xtalk_cancel(), which synchronously waits in
cancel_work_sync(&nau8825->xtalk_work).

Concurrently, when crosstalk measurement reaches NAU8825_XTALK_DONE,
nau8825_xtalk_work() calls snd_soc_jack_report(). When the jack has
DAPM pins attached, snd_soc_jack_report() updates pin state and calls
snd_soc_dapm_sync(), which attempts to acquire card->dapm_mutex:

  snd_soc_dapm_sync() [holds card->dapm_mutex]
    -> nau8825_set_bias_level(SND_SOC_BIAS_OFF)
      -> nau8825_xtalk_cancel()
        -> cancel_work_sync(&nau8825->xtalk_work) [waits for xtalk_work]

  nau8825_xtalk_work()
    -> snd_soc_jack_report()
      -> snd_soc_dapm_sync()
        -> mutex_lock(&card->dapm_mutex) [blocks]

Controlled QEMU Observation
---------------------------
In a 5-vCPU x86_64 SMP QEMU VM (CONFIG_PROVE_LOCKING=y) on ec4bfec84a86,
an out-of-tree module with a simulated regmap and a headset jack DAPM
pin raced nau8825_set_bias_level(SND_SOC_BIAS_OFF) under
card->dapm_mutex against nau8825_xtalk_work() during its native
measurement sleep (without kprobe delays). Both tasks blocked in mutual
wait across our 4.5s watchdog window. No physical Nuvoton NAU8825 codec
hardware was tested.

Design Question
---------------
How would the maintainers prefer to handle snd_soc_jack_report()
deferral or cancellation when bias transitions to SND_SOC_BIAS_OFF
concurrently with crosstalk completion, jack eject, or system suspend?

Best regards,
Pei Wang

