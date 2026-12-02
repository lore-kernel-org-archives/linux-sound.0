Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=52.187.6.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796180878;
	b=5mSzDAwf/DLXq/19wrgS4NJrydmz2aLliOWqYxjqZ2Mr4mWgGyngPl7Twk+b+/z7K6+P
	 5iXI7+wFydZQkyddYmR6xBQRm3fLDyMKXGZdY0y5xMtzqr2WRjc+pO4mUkx6H1nsRUSB5
	 qLvVdxcKxyYVW1j5iSEv9U0vZSScVfpzXq28pEc420iPjlJ6/2OgoYsOBWvTmcA1/bKxw
	 6damsaLVuhZkP8DQ0zTgx32PxMwlqtdY5fdvc1EFP958ue757r6hFc1ae5rYh4Ze74n8L
	 sVDVYzd5nAcYR6y9FHdMgBsjha7JnDI34S019NCwh/t0zw4FBUieIGssMVNvEUe40ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796180878;
	h=DMARC-Filter:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=loLhe94YsWVEZn5e1z24Lf1xvOi9XnXFdGAUWtkU4u0=;
	b=TVY0vnREIml8oa+OGvwKyIehmMV0FTnqsR/VWydGwdYbqbWY8BoTfM2MaaS5++CmxEV1
	 LEhGsQIGnU+K8UVooVb3zsVFNIrE+hyQnlbKRLC+9QDZuYkzndWoDscEBQiThl0ZXrG3R
	 F9hPQbKhqoK6z50jQJsqUg4OoPb85McMLQTqOpYQ8n4gUet7jopS6bNKnNtVc+e36CU3C
	 hg3e6O4JX1ZMjgSjsKCstBFterd8/OzvXMhO3Ch+dD7WfX+fiRrPtpvXKB4qq0rgzaesM
	 5+szzRX6Pi4CWoG1SeRInaQafUkbZNAlDHExctC4UxALM95WS1HyTiZbx01/kJOrXHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=hust.edu.cn;
	spf=pass smtp.mailfrom=hust.edu.cn;
	arc=none smtp.remote-ip=52.187.6.220
Received: from azure-sdnproxy.icoremail.net (azure-sdnproxy.icoremail.net [52.187.6.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C97C1606A31A;
	Wed,  2 Dec 2026 03:07:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C97C1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=hust.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hust.edu.cn
Received: from hust.edu.cn (unknown [172.16.0.52])
	by app1 (Coremail) with UTF8SMTP id IAEQrMBGi8yJiw9r4l84AA--.7697S2;
	Wed, 02 Dec 2026 11:07:53 +0800 (CST)
Received: from [222.20.126.109] (unknown [222.20.126.109])
	by gateway (Coremail) with SMTP id _____wA32zwhiw9rhI04AA--.32988S5;
	Wed, 02 Dec 2026 11:07:42 +0800 (CST)
From: Hanxiang Xu <xuhx@hust.edu.cn>
To: Takashi Iwai <tiwai@suse.com>, Jaroslav Kysela <perex@perex.cz>
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH] ALSA: emu8000: shut down the pcm timer before freeing snd_emu8k_pcm
Date: Tue, 02 Dec 2026 10:33:00 +0800
Message-ID: <20261202103300.4-1-xuhx@hust.edu.cn>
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
X-CM-TRANSID:IAEQrMBGi8yJiw9r4l84AA--.7697S2
Authentication-Results: app1; spf=neutral smtp.mail=xuhx@hust.edu.cn;
X-Coremail-Antispam: 1UD129KBjvJXoW7Ary8Zr1DGrWrtrW8Jry5Jwb_yoW8WrW5pF
	45Gw1fKr1kZr4xWFs7Zw4kuFyayws7tF4UKws5Ca1Fkr43Jw18WFWUJr409F42k3929Fsx
	tFWrXrZxGrZ5CrJanT9S1TB71UUUUUDqnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUU9Gb7Iv0xC_Kw4lb4IE77IF4wAFc2x0x2IEx4CE42xK8VAvwI8I
	cIk0rVWrJVCq3wA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjx
	v20xvE14v26w1j6s0DM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r4UJVWxJr1l84ACjcxK
	6I8E87Iv67AKxVW0oVCq3wA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_GcCE3s1le2I262IYc4
	CY6c8Ij28IcVAaY2xG8wAqjxCEc2xF0cIa020Ex4CE44I27wAqx4xG64xvF2IEw4CE5I8C
	rVC2j2WlYx0EF7xvrVAajcxG14v26r4UJVWxJr1lYx0E74AGY7Cv6cx26r4fZr1UJr1lYx
	0Ec7CjxVAajcxG14v26r4UJVWxJr1lOx8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcVAKI48J
	MxkIecxEwVCm-wCF04k20xvY0x0EwIxGrwCF04k20xvE74AGY7Cv6cx26r4fZr1UJr1l4I
	8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AK
	xVWUGVWUWwC2zVAF1VAY17CE14v26r126r1DMIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcV
	AFwI0_Xr0_Ar1lIxAIcVC0I7IYx2IY6xkF7I0E14v26r4j6F4UMIIF0xvE42xK8VAvwI8I
	cIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVWxJVW8Jr1lIxAIcVC2z280aVCY1x0267AKxV
	W8JVW8JrUvcSsGvfC2KfnxnUUI43ZEXa7IUY5Ma5UUUUU==
X-CM-SenderInfo: bgsqjkayqyjmo6kx23oohg3hdfq/

emu8k_pcm_timer_func() re-arms itself unconditionally every jiffy
while the stream runs (emu8000_pcm.c:200), without checking
rec->timer_running or rec->running.  stop_voice() only performs a
non-synchronizing timer_delete(), so a callback that is already
dequeued on another CPU re-arms the timer after the stop believes it
dead.  emu8k_pcm_close() then kfree()s the struct with the timer
still armed, and the timer core executes the callback on the freed
memory (and re-arms the freed timer_list).

Check the stop flag inside the callback before re-arming, and shut
the timer down synchronously in emu8k_pcm_close() before freeing the
struct.

Cc: <stable@vger.kernel.org>
Signed-off-by: Hanxiang Xu <xuhx@hust.edu.cn>
---
 sound/isa/sb/emu8000_pcm.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletions(-)

diff --git a/sound/isa/sb/emu8000_pcm.c b/sound/isa/sb/emu8000_pcm.c
index d2ca70aad1621eecfe1dc39451cb100c85ed3a29..360e0d05a5fd6398feb26bf2efeb64900e479ee9 100644
@@ -197,7 +197,8 @@
 		rec->last_ptr = ptr;
 
 		/* reprogram timer */
-		mod_timer(&rec->timer, jiffies + 1);
+		if (rec->timer_running)
+			mod_timer(&rec->timer, jiffies + 1);
 
 		/* update period */
 		if (rec->period_pos >= (int)rec->period_size) {
@@ -246,6 +247,8 @@ static int emu8k_pcm_close(struct snd_pcm_substream *subs)
 static int emu8k_pcm_close(struct snd_pcm_substream *subs)
 {
 	struct snd_emu8k_pcm *rec = subs->runtime->private_data;
+
+	timer_shutdown_sync(&rec->timer);
 	kfree(rec);
 	subs->runtime->private_data = NULL;
 	return 0;
-- 
2.43.0

