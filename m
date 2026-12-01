Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.164.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796124963;
	b=ak4pPSWJXYHPMvI3Ssohdh0xbqHuc8nmXs5TqTZ+4zah3mAtiYtfopjQ1XiGNvpt0t/D
	 blFj7Tds71P6VFcNlSgL2PcEYFNN6LbMMN10n/bzA1BPkqTDQRDnQtEQCDKoHKj3o5YJ1
	 314M7Emaa6YwGvJnZnJzweXryFEigdamMQNsxM3WQtvSdCJd+3qe6o3mI9i/QYdptfWuM
	 F4nQQ/Os9MaeF53lm9kxpAvGIzEtBSiH4MVnwVTwfG2epzdKuIImCzImYgb08E9EvTPJo
	 rJb8OceOYZK8m9aZ1M8D++2z6ZZOs2v69avSlyl4M9jUp9xdoCWCGOzelmwAcN5aJrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796124963;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=T1S0LX+WAKSg2EbqLGYutdH19lNlxBHRiTkftkxSrVA=;
	b=vQOHgbafNINJdvevpv6KKVKvhoezoUYo7tA5Ia2J2dVXZ0zvWm2cpvRzJLloJiDebMrA
	 uUNhE/UeS2P02AZWCkpIp4cbQzgZigCZGxMcuxKMfNcjZucQhnNe6er75oAFwWxboJANK
	 1vcN8QEmXI4EimU2LkfDTBoxGDiq88Ssw1L4AkhkJwUHa40L4ah8OILM1IYdQK8zmKDXc
	 GIgMr+xY4LxeGHZT9msDBx09DCl64JOWiuo8yYcQWuH0aspGY256iDdMyiS9SW3uG/zuW
	 0KcSub1qAPtKONXtg8zWcR2mpB9WnZx2dS8+ml2NX/YdqkqLM11N5mxpokVnM4+F9Pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.xidian.edu.cn;
	spf=pass smtp.mailfrom=stu.xidian.edu.cn;
	arc=none smtp.remote-ip=162.243.164.118
Received: from zg8tmtyylji0my4xnjqumte4.icoremail.net (zg8tmtyylji0my4xnjqumte4.icoremail.net [162.243.164.118])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D0478606A31A;
	Tue,  1 Dec 2026 11:35:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0478606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.xidian.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.xidian.edu.cn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=stu.xidian.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-Id:In-Reply-To:References:MIME-Version:
	Content-Transfer-Encoding; bh=T1S0LX+WAKSg2EbqLGYutdH19lNlxBHRiT
	kftkxSrVA=; b=q/xpXs/a0epJjVqbiibSLa45OOHAjZupbyijRbMrk30akEllE3
	3sf/SnCgaCxNbDXONkJ/VXCRx3Ug4B3W5p6e5o4Kt+Rf001xGzeW1T3CeTEa28oN
	3m9BmWKff08k0K4TOlsndsSRWpZP+65w3nYQdGYSh0Az+Tf/Vsa0Zx8TE=
Received: from user-virtual-machine.localdomain (unknown [113.200.174.74])
	by hzbj-edu-front-4.icoremail.net (Coremail) with UTF8SMTPA id BrQMCkA2VPoOsQ5rHmRvAg--.56301S2;
	Tue, 01 Dec 2026 19:35:43 +0800 (CST)
From: YuanZhe Liu <25031212351@stu.xidian.edu.cn>
To: Takashi Iwai <tiwai@suse.de>
Cc: Jaroslav Kysela <perex@perex.cz>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Bin Yu <byu@xidian.edu.cn>,
	Cheng Wen <wencheng@xidian.edu.cn>
Subject: [PATCH v2 0/2] ALSA: 6fire: avoid resubmitting an active URB
Date: Tue,  1 Dec 2026 19:35:39 +0800
Message-Id: <20261201113541.6237-1-25031212351@stu.xidian.edu.cn>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <87o6b5z4e0.wl-tiwai@suse.de>
References: <87o6b5z4e0.wl-tiwai@suse.de>
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:BrQMCkA2VPoOsQ5rHmRvAg--.56301S2
X-Coremail-Antispam: 1UD129KBjvJXoW7Gr1rCFW3uF4UJw4rJFWrKrg_yoW8JF4UpF
	Z5Wa45CF1kGFWavr43Kr48ZF9YkFs7CFWUWF4Sgay5Cr4UXr1Uta1jkay5trW8X34kWa4U
	Cw4jvw1rGFs0kaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUvGb7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26r1j6r4UM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Jr0_JF4l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Jr0_Gr1l84ACjcxK6I8E87Iv67AKxVW8Jr0_Cr1UM28EF7xvwV
	C2z280aVCY1x0267AKxVW8Jr0_Cr1UM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq
	07x20xvEncxIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1j6r
	18McIj6I8E87Iv67AKxVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vI
	r41lc7CjxVAaw2AFwI0_JF0_Jw1l42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr
	0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY
	17CE14v26r126r1DMIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAIcV
	C0I7IYx2IY6xkF7I0E14v26r1j6r4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY
	6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E14v26r4j6r4UJbIYCTnIWIevJa
	73UjIFyTuYvjxUgR6zDUUUU
X-CM-SenderInfo: ysvqjiysrsjkur6v33wo0lvxldqovvfxof0/1tbiAQUOD2sNkVrOwQACsl

The 6fire driver submits URBs from callbacks that do not own them, and the
USB core complains when the URB is still queued:

  URB 000000003ec29e65 submitted while active
  WARNING: drivers/usb/core/urb.c:379 at usb_submit_urb

There are two independent paths.  The MIDI output resubmits rt->out_urb
after the stream was stopped while the previous transfer was still in
flight, and the PCM capture handler unconditionally resubmits the
playback URB paired with the capture URB that has just completed.

Both patches make the driver check whether the URB is still queued, as
sound/usb/midi.c does with active_urbs, and leave the data to the
completion handler instead of submitting an active URB.

v1 -> v2:
- Clear rt->out also when the resubmission fails in the MIDI completion
  handler; otherwise a later trigger(1) returns early at the rt->out
  check and the stream stays stalled.  Pointed out by the Sashiko
  review.


YuanZhe Liu (2):
  ALSA: 6fire: Don't resubmit an active MIDI URB
  ALSA: 6fire: Don't resubmit an active PCM out URB

 sound/usb/6fire/midi.c | 24 +++++++++++++++++++-----
 sound/usb/6fire/midi.h |  1 +
 sound/usb/6fire/pcm.c  | 16 +++++++++++++++-
 sound/usb/6fire/pcm.h  |  2 ++
 4 files changed, 37 insertions(+), 6 deletions(-)

-- 
2.34.1

