Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=206.189.79.184
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797920720;
	b=II+i9nCf18orVZpYhTUzbJPszyJcfJFiLOSARxTZtzyeCvViy3QmR9s+FKWQrXsdV1PB
	 dlQHIS6mSg3nod7OjH5pkVRTLP0z2JoCv384geB3n4xqDAOolouEwjHOZSW3hrouzTAdV
	 aZ3gVsy/jbKbz+N5epRYxQqGJSozHWumF8lsWxe5/W2TYS2VwvF0gJWrA0VQxJ5/XVyGy
	 IKslnrZ4lk8+U3zHHPyXO8R1Fyqa5iJFiyq5+Si+7MVZRH4QiiCb4TW5AErQQgFzUwN8k
	 QL1xWIrtXcC0K22Tr0vL5jMnfmVY1MvSD7EQe45R8LTc/jNSKHY8RPCj0hypKpwA+3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797920720;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:Content-Type:Content-Transfer-Encoding:MIME-Version:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=X36Q3Ah5bBW8z+rCOhuITP0jo2CWqQzOYzk61CU8l6I=;
	b=Aq5RhKWZ7QBHMETXiFQT+XCf7fkv53PdFfgQjusbjzP9+NkT6b57P6BcIYbw/clFNxx9
	 a5AQMoDFk7dRu3TdeMwyZoZ+1z5kksL/aLN0l3DOzrka0cNe7RE46MIjOxKvYfqTt2Mix
	 q4cVyAwZ/Hf4wXcyMU8temP0QNjSD7sr+n19zzOmLPrM4BY0Vq4Vz39c3vLEJfRraxSgl
	 gYv1iiI0D6jm3gKKsm6ukkRDyYn72XHhAxBWlaPt+vJ3MLwTaWJzn74RFeRdKzSD3uQVF
	 fj0CX+8sq4JMQoYKwCC9uyB3RKlwWZFMMXRDCcdxHzuzj22WgwA4rb0AIUyd9UpgamQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=whu.edu.cn;
	spf=pass smtp.mailfrom=whu.edu.cn;
	dkim=pass header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=UqWjc4Fq;
	arc=none smtp.remote-ip=206.189.79.184
Received: from zg8tmja2lje4os43os4xodqa.icoremail.net (zg8tmja2lje4os43os4xodqa.icoremail.net [206.189.79.184])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0F203606A31A;
	Tue, 22 Dec 2026 06:25:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F203606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=UqWjc4Fq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=whu.edu.cn; s=dkim; h=Received:Received:From:To:Cc:Subject:
	Date:Message-ID:Content-Type:Content-Transfer-Encoding:
	MIME-Version; bh=X36Q3Ah5bBW8z+rCOhuITP0jo2CWqQzOYzk61CU8l6I=;
	b=UqWjc4FqHCZMoHzy+BERPcZs9zH2iheso8hVT0TECVzseBil6E/swtbqatgtCO
	5YgDWXzodsr+m0DqYJtkAmPusI144ObGzaPJiKfg1o0HOT5UfqqGGv2GVHGob1se
	OIE329c2WCD7kE/PqqvP+zXiNqmmG9N8Os/Jn0SjqlIK4=
Received: from whu.edu.cn (unknown [10.1.14.8])
	by app2 (Coremail) with UTF8SMTP id Bw4BCgC3rRjGFypr+mCMAA--.37551S2;
	Tue, 22 Dec 2026 14:25:10 +0800 (CST)
Received: from [127.0.0.1] (unknown [10.201.66.174])
	by mtasvr (Coremail) with SMTP id _____wCHQt3EFypr3n4dAQ--.53092S2;
	Tue, 22 Dec 2026 14:25:09 +0800 (CST)
From: Keqin Zhang <2024302183046@whu.edu.cn>
To: Srinivas Kandagatla <srini@kernel.org>,
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: [PATCH] ASoC: codecs: wcd-mbhc-v2: cancel mbhc_plug_detect_work
 outside mbhc->lock
Date: Tue, 22 Dec 2026 14:25:09 +0800
Message-ID: <179792070902.243262.14130061504374307064@whu.edu.cn>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:Bw4BCgC3rRjGFypr+mCMAA--.37551S2
Authentication-Results: app2; spf=neutral smtp.mail=2024302183046@whu.
	edu.cn;
X-Coremail-Antispam: 1UD129KBjvJXoW7Zr4rZw4UAF47ArW5XrWDJwb_yoW8tr4xp3
	9Iq3s8trWUCFyv9w4vyF1DGFW093s5G398GFyUJFWUAwn3WF1UXa18G3WqvFyjyrWxXanI
	qr4qvryrCF4rGF7anT9S1TB71UUUUjUqnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUBab7Iv0xC_Kw4lb4IE77IF4wAFc2x0x2IEx4CE42xK8VAvwI8I
	cIk0rVWrJVCq3wA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjx
	v20xvE14v26w1j6s0DM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26F4j6r4UJwA2z4x0Y4vE
	x4A2jsIE14v26rxl6s0DM28EF7xvwVC2z280aVCY1x0267AKxVW0oVCq3wAaw2AFwI0_Jr
	v_JF1lnxkEFVAIw20F6cxK64vIFxWle2I262IYc4CY6c8Ij28IcVAaY2xG8wAqjxCEc2xF
	0cIa020Ex4CE44I27wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E74AGY7Cv6cx26r4xMc
	vjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvEwIxGrwCY1x0262kKe7AKxVWUAVWUtwCY02Av
	z4vE-syl42xK82IYc2Ij64vIr41l42xK82IY6x8ErcxFaVAv8VW8CwCFx2IqxVCFs4IE7x
	kEbVWUJVW8JwCFI7km07C267AKxVWUXVWUAwC20s026c02F40E14v26r1j6r18MI8I3I0E
	7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI0_Jw0_GFylIxkGc2Ij64vIr41lIxAIcV
	C0I7IYx2IY67AKxVWUJVWUCwCI42IY6xIIjxv20xvEc7CjxVAFwI0_Jr0_Gr1lIxAIcVCF
	04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v26r4UJVWxJr1lIxAIcVC2z280aV
	CY1x0267AKxVW8Jr0_Cr1UYxBIdaVFxhVjvjDU0xZFpf9x07jWeHgUUUUU=
X-CM-SenderInfo: qsqskjqqsrmjqquwq4lkxovvfxof0/1tbiAQYJCGspRmUfKgAAsS

In wcd_mbhc_deinit(), cancel_work_sync(&mbhc->mbhc_plug_detect_work) is
called while holding mbhc->lock. However, mbhc_plug_detect_fn()
acquires mbhc->lock at entry, creating an ABBA deadlock if the work item
is running or queued when wcd_mbhc_deinit() executes.

Additionally, mbhc_plug_detect_fn() can schedule mbhc->correct_plug_swch
via wcd_mbhc_adc_detect_plug_type(), so cancelling mbhc_plug_detect_work
after wcd_cancel_hs_detect_plug() could allow correct_plug_swch to be
re-armed during teardown.

Cancel mbhc_plug_detect_work before acquiring mbhc->lock and before
calling wcd_cancel_hs_detect_plug(). All IRQs have already been freed at
this point, and wcd_cancel_hs_detect_plug() handles dropping and
reacquiring mbhc->lock around its own cancel_work_sync().

Fixes: 0c105997eefd ("ASoC: codec: wcd-mbhc-v2: add support when connected behind an USB-C audio mux")
Cc: stable@vger.kernel.org
Signed-off-by: Keqin Zhang <2024302183046@whu.edu.cn>
---
Hi maintainers,

I noticed this potential deadlock while reviewing the code paths on
v7.4-rc4 and would appreciate your review on this minimal fix.  Please
let me know if you prefer a different locking order or any adjustments
to the commit message or Fixes tag.

Thank you very much for your time and review.

Best regards,
Keqin Zhang

 sound/soc/codecs/wcd-mbhc-v2.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/sound/soc/codecs/wcd-mbhc-v2.c b/sound/soc/codecs/wcd-mbhc-v2.c
index 850be84d65ce..2fcb5c4fe17e 100644
--- a/sound/soc/codecs/wcd-mbhc-v2.c
+++ b/sound/soc/codecs/wcd-mbhc-v2.c
@@ -1622,9 +1622,9 @@ void wcd_mbhc_deinit(struct wcd_mbhc *mbhc)
 	free_irq(mbhc->intr_ids->mbhc_btn_press_intr, mbhc);
 	free_irq(mbhc->intr_ids->mbhc_sw_intr, mbhc);
 
+	cancel_work_sync(&mbhc->mbhc_plug_detect_work);
 	mutex_lock(&mbhc->lock);
 	wcd_cancel_hs_detect_plug(mbhc,	&mbhc->correct_plug_swch);
-	cancel_work_sync(&mbhc->mbhc_plug_detect_work);
 	mutex_unlock(&mbhc->lock);
 
 	kfree(mbhc);

base-commit: 7cd8495c0f16275c4f9abe1cef09a7b5fcd6d046
-- 
2.43.0

