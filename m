Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.101.248.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796179438;
	b=PjCCbiQzlhYhpp7ra0V4aDCwS0y/U+SCtLuWVTpriQRfnBnPMwhLpIQmPHB4OK+26gqW
	 zyM8m3iEtFp54lMnaq5SqR6H90gPJKCt4q6tXGFTTkhPN2chHO4nuYejjZaqflxtx72ba
	 wk5eXSgCCzk1Ye0z6qpS6ixykT2THTj4VBUWP/oxqy6F2ciBdcuq1gY843ilX8MmGV95h
	 uzMxd9P3MjsQl2KmGobwEIDOU1BdO2+gCmbcqTzPPMZahB4DbDNZ3iKLPCvQCFhQ9yX/C
	 blJkvEpb+Afh8X5p2PMgImtOnjCh4J8vw89BTHH8dcc3mn29vrjGLjd1VzzvxBHl+Sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796179438;
	h=DMARC-Filter:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=LBwQew5xwbCoYuSy20wQ1/axWKHA+6cCKYQLuxMnrzI=;
	b=i5g1chrxJKwCXoyLO7Kbjc/X8PJ6juNhkWhMEhq4Tvsa4gG4I+Arx4V+vjyh2FHhdJog
	 w4j994/mcXZdPmbI9cjvgk0eIsc8T6Wa+s2dK0hQntQa0tCMsAipsFdqStImWck3oheYh
	 NAI72tuWPNpdVTzr08ebcEdj/FXGAz+TU7YSy0idYJyS71Ysnombz0Httcte8Z+2nw/D9
	 3Ojviy+HwbSsaOb9ManoQHVlVVQbUEDVWsgHzaZELzLayQxtYiLKNM1BD/K907PVJAuDs
	 +ZsdwVUnjzHYyWuse3N9aFDkemosrHlEogGpaQBK3uTc2wOM2FZrQcdnbsRIghhu9Nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=hust.edu.cn;
	spf=pass smtp.mailfrom=hust.edu.cn;
	arc=none smtp.remote-ip=46.101.248.176
Received: from zg8tndyumtaxlji0oc4xnzya.icoremail.net (zg8tndyumtaxlji0oc4xnzya.icoremail.net [46.101.248.176])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C0AA8606A329;
	Wed,  2 Dec 2026 02:43:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0AA8606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=hust.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hust.edu.cn
Received: from hust.edu.cn (unknown [172.16.0.50])
	by app1 (Coremail) with UTF8SMTP id IAEQrMBmr9DqhQ9rPT04AA--.21855S2;
	Wed, 02 Dec 2026 10:43:54 +0800 (CST)
Received: from [222.20.126.109] (unknown [222.20.126.109])
	by gateway (Coremail) with SMTP id _____wDHsDbLhQ9rC2yMAA--.21218S6;
	Wed, 02 Dec 2026 10:43:47 +0800 (CST)
From: Hanxiang Xu <xuhx@hust.edu.cn>
To: Takashi Iwai <tiwai@suse.com>, Jaroslav Kysela <perex@perex.cz>
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH] ALSA: emu8000: sync the PCM emulation timer before freeing
  snd_emu8k_pcm (uaf from the in-flight softirq callback)
Date: Wed, 02 Dec 2026 02:20:39 +0800
Message-ID: <20261202022039.1-1-xuhx@hust.edu.cn>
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
X-CM-TRANSID:IAEQrMBmr9DqhQ9rPT04AA--.21855S2
Authentication-Results: app1; spf=neutral smtp.mail=xuhx@hust.edu.cn;
X-Coremail-Antispam: 1UD129KBjvJXoW7KrWDJry5XryDGFWrXFWrZrb_yoW8CFWkpF
	WrKF1ayrykZr48Jrn2qw4kCFy8Aw4xtFy2k34Iqa1ayF43XF4FqFyUCrsrWF4akrZ29F47
	ta1rtrZxJrZ8CrJanT9S1TB71UUUUUJqnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUHjb7Iv0xC_Kw4lb4IE77IF4wAFc2x0x2IEx4CE42xK8VAvwI8I
	cIk0rVWrJVCq3wA2jI8I6cxK6x804I0_JFv_Gryl8cAvFVAK0II2c7xJM28CjxkF64kEwV
	A0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVWDJVCq3wA2z4x0Y4vE2Ix0cI8IcVCY1x02
	67AKxVW8Jr0_Cr1UM28EF7xvwVC2z280aVAFwI0_GcCE3s1l84ACjcxK6I8E87Iv6xkF7I
	0E14v26rxl6s0DM2kKe7AKxVWUXVWUAwAS0I0E0xvYzxvE52x082IY62kv0487Mc804VCY
	07AIYIkI8VC2zVCFFI0UMc02F40EFcxC0VAKzVAqx4xG6I80ewAv7VACjcxG62k0Y48FwI
	0_Gr1j6F4UJwAv7VCjz48v1sIEY20_GFW3Jr1UJwAv7VCY1x0262k0Y48FwI0_Gr1j6F4U
	JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IY64vIr41lc7CjxVAaw2AFwI0_JF0_Jw1lc7
	CjxVAKzI0EY4vE52x082I5MxkIecxEwVCm-wCF04k20xvY0x0EwIxGrwCF04k20xvE74AG
	Y7Cv6cx26r4fZr1UJr1l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJV
	WUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r126r1DMIIYrxkI7VAK
	I48JMIIF0xvE2Ix0cI8IcVAFwI0_Xr0_Ar1lIxAIcVC0I7IYx2IY6xkF7I0E14v26r4j6F
	4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVW8JVWxJwCI42IY
	6I8E87Iv6xkF7I0E14v26r4j6r4UJbIYCTnIWIevJa73UjIFyTuYvjxUB038DUUUU
X-CM-SenderInfo: bgsqjkayqyjmo6kx23oohg3hdfq/

The emu8000 PCM emulation drives its period handling from a timer
that re-arms itself every jiffie (emu8k_pcm_timer_func() ->
mod_timer() inside the rec->timer_lock section).  Stopping the stream
uses the non-synchronizing timer_delete() (stop_voice()), which
cannot affect a callback instance that is already executing in
softirq context, and emu8k_pcm_close() then kfree()s rec with no
timer_delete_sync() and nothing stops a running instance from
re-arming.  An in-flight emu8k_pcm_timer_func() therefore continues
on freed memory: it dereferences rec->emu, locks the freed
rec->timer_lock, writes rec->period_pos, re-arms the freed timer (a
ghost timer firing every tick), and reads rec->substream for
snd_pcm_period_elapsed().  stop_voice() runs under the stream
spinlock, so the sync cannot be added there - but close() is process
context.

Gate the re-arm on rec->timer_running (under the rec->timer_lock that
stop_voice() already clears) and wait for an in-flight callback with
timer_delete_sync() before kfree(rec) in emu8k_pcm_close().

Cc: <stable@vger.kernel.org>
Signed-off-by: Hanxiang Xu <xuhx@hust.edu.cn>
---

 1 file changed, 4 insertions(+), 0 deletions(-)

diff --git a/sound/isa/sb/emu8000_pcm.c b/sound/isa/sb/emu8000_pcm.c
index d2ca70a..ec26705 100644
--- a/sound/isa/sb/emu8000_pcm.c
+++ b/sound/isa/sb/emu8000_pcm.c
@@ -187,6 +187,8 @@
 	bool period_elapsed = false;
 
 	scoped_guard(spinlock, &rec->timer_lock) {
+		if (!rec->timer_running)
+			return;
 		/* update the current pointer */
 		ptr = emu8k_get_curpos(rec, 0);
 		if (ptr < rec->last_ptr)
@@ -246,6 +248,8 @@
 static int emu8k_pcm_close(struct snd_pcm_substream *subs)
 {
 	struct snd_emu8k_pcm *rec = subs->runtime->private_data;
+
+	timer_delete_sync(&rec->timer);
 	kfree(rec);
 	subs->runtime->private_data = NULL;
 	return 0;
-- 
2.43.0

