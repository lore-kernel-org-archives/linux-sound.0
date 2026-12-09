Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=82.195.75.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796826894;
	b=hA69ByUXILpUn0ww4EndJKSNeQICu+Y9y4hXmB5YvHyPfbJHqkT0AuWigbR1azM5Yj2D
	 0vPXTmzqhUySPIQfTSJNkbA02MflI3mdBTxdzt3KZcupv/O8nbZmvm3f9UER+rc9UOGn1
	 fOihptniKPREcsaBbf/kimSl9CONOFTKsbgzkkZkMDUKzWMyLJAKlDN+yUz11Q4Yj6GF4
	 Qym7HPuf6ESJob17RZfX1HjEVS3z7QOmGsluB++qoWApImunNWrX+GhfgOT2U6NsxGRmM
	 J4ZmCjYWLnMJdd3+l0fb6q3jpuWCo5vdqFHSfOhgOpKTmmaMtV1duzBJAzWxpth2cFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796826894;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Debian-User;
	bh=WF1XsXFP1u5F2EZPjejYSwAmO0Gx/dajISS323OfSSM=;
	b=q5EDZzQ8gqMQSB3Vcr1vQ0lseEPJX3ST7HD0vc3kT/lOIEq8KdnyoYTlgyquvQ3nt4DU
	 ihaXibAldZ/1mHzdyU3qwoYevdZWxKBs8vOXHP37xv/TqMrWKmoucLscfkDEc+orUXAx0
	 j8QWtsP07Jlljtnq3Loe99DEWeielKgeHtEHJSxZgB14Djqn5sGGg140GTYG4KeTFO4lJ
	 fEH2ccnNZXGmELGK8WvWv45zfvU32QzXdFm2YDZPc3iPR3IdvpIAe/5X7J/UpEX+Zu9Dq
	 lEJba19+NkleVr06yEqxXEt5gpEuuSEeHUN2FC6Os6HMuLota12ace9opykIe9pC4Fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=debian.org;
	spf=pass smtp.mailfrom=debian.org;
	dkim=pass header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=FONPi0p6;
	arc=none smtp.remote-ip=82.195.75.108
Received: from stravinsky.debian.org (stravinsky.debian.org [82.195.75.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4820C606A33C;
	Wed,  9 Dec 2026 14:34:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4820C606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=debian.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=debian.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=FONPi0p6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=debian.org;
	s=smtpauto.stravinsky; h=X-Debian-User:Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=WF1XsXFP1u5F2EZPjejYSwAmO0Gx/dajISS323OfSSM=; b=FONPi0p6JoMsR8AjfP1ji7jS6y
	PjOk3hr8ohUYpS3HxtdVN6Iw1vF89kqR5TuzPvGnwVfOJ1uYhKPzQyJi0gFGjGRZC3qq3bFv4jkca
	dCWo78Ppr6/xKtACSblD8D0bhAWUSRrj5mUKJb6nRL+Ckek4v6Gal507g90ijZP/kvgYMpfY2KXCK
	/OCIBL8HCSO9oJ9KOUwYAu3Epl7FgMLD/5CPU0ZO/qrwepSpapHJf04ul3hYnOJMLj2/xKzQS64Uc
	wzRWFk/IlKN5ZEpKqHbfIwlVj64zl42zobVdEKBnj2lGeSyojt1ovDcqULn3CzkFBLU1K0TG845pe
	14CC6tFQ==;
Received: from authenticated-user
	by stravinsky.debian.org with esmtpsa (TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
	(Exim 4.96)
	(envelope-from <fourdollars@debian.org>)
	id 1xbIkl-0077cN-1G;
	Wed, 09 Dec 2026 14:34:43 +0000
From: Shih-Yuan Lee <fourdollars@debian.org>
To: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>
Cc: Andrea Righi <arighi@nvidia.com>,
	linux-sound@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Shih-Yuan Lee <fourdollars@debian.org>
Subject: [PATCH v3 1/3] ALSA: hda: Fix unbind PM/jack teardown ordering and skip blocked jacks on poll
Date: Wed,  9 Dec 2026 22:34:29 +0800
Message-Id: <20261209143431.19529-2-fourdollars@debian.org>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261209143431.19529-1-fourdollars@debian.org>
References: <20261209143431.19529-1-fourdollars@debian.org>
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
X-Debian-User: fourdollars

Fix three core HD-audio codec teardown and jack-polling races:

1. In hda_codec_driver_remove(), driver->ops->remove() currently runs
   before snd_hda_codec_cleanup_for_unbind() calls pm_runtime_disable().
   Because __device_release_driver() drops its runtime PM reference before
   invoking device_remove(), pm_wq can run hda_codec_runtime_suspend() ->
   driver->ops->suspend() concurrently with or after ->remove() frees
   codec->spec, causing a use-after-free.  Pin runtime PM active with
   pm_runtime_get_sync() across ->remove() and
   snd_hda_codec_cleanup_for_unbind() (canceling jackpoll_work again in
   case resuming re-armed it), then drop the reference with
   pm_runtime_put_noidle() once runtime PM is disabled.

2. In hda_codec_driver_remove(), snd_hda_jack_tbl_disconnect() runs before
   driver->ops->remove(), unregistering jack->input_dev while codec-private
   delayed jack detection work (canceled in ->remove()) may still call
   snd_jack_report().  Move snd_hda_jack_tbl_disconnect() after
   driver->ops->remove().

3. In snd_hda_jack_set_dirty_all() and snd_hda_jack_poll_all(), skip jack
   entries with block_report set so software-managed or transitional jacks
   are not overwritten with hardware pin sense during jackpoll_ms ticks or
   resume.

Fixes: 37c4fd0db7c9 ("ALSA: hda: Do disconnect jacks at codec unbind")
Fixes: 26a6cb6cca22 ("ALSA: hda - Implement a poll loop for jacks as a module parameter")
Signed-off-by: Shih-Yuan Lee <fourdollars@debian.org>
---
 sound/hda/common/bind.c | 13 ++++++++++++-
 sound/hda/common/jack.c |  5 +++--
 2 files changed, 15 insertions(+), 3 deletions(-)

diff --git a/sound/hda/common/bind.c b/sound/hda/common/bind.c
index 66949c4ff21f..af784acc9ab4 100644
--- a/sound/hda/common/bind.c
+++ b/sound/hda/common/bind.c
@@ -10,6 +10,7 @@
 #include <linux/module.h>
 #include <linux/export.h>
 #include <linux/pm.h>
+#include <linux/pm_runtime.h>
 #include <sound/core.h>
 #include <sound/hda_codec.h>
 #include "hda_local.h"
@@ -197,14 +198,24 @@ static int hda_codec_driver_remove(struct device *dev)
 
 	guard(mutex)(&codec->bus->core.codec_bind_lock);
 	snd_hda_codec_disconnect_pcms(codec);
-	snd_hda_jack_tbl_disconnect(codec);
 	hda_codec_sync_pcm_files(codec);
 	snd_refcount_sync(&codec->pcm_ref);
 	snd_power_sync_ref(codec->bus->card);
 
+	/*
+	 * Pin runtime PM active across ->remove() so pm_wq cannot race
+	 * driver->ops->suspend()/resume() against codec->spec teardown
+	 * before snd_hda_codec_cleanup_for_unbind() disables runtime PM.
+	 * Cancel jackpoll_work again in case resuming re-armed it.
+	 */
+	pm_runtime_get_sync(dev);
+	cancel_delayed_work_sync(&codec->jackpoll_work);
+
 	if (driver->ops->remove)
 		driver->ops->remove(codec);
+	snd_hda_jack_tbl_disconnect(codec);
 	snd_hda_codec_cleanup_for_unbind(codec);
+	pm_runtime_put_noidle(dev);
 	codec->preset = NULL;
 	module_put(dev->driver->owner);
 	return 0;
diff --git a/sound/hda/common/jack.c b/sound/hda/common/jack.c
index 9fda0bdd97e9..7de7dacb0d1a 100644
--- a/sound/hda/common/jack.c
+++ b/sound/hda/common/jack.c
@@ -253,7 +253,7 @@ void snd_hda_jack_set_dirty_all(struct hda_codec *codec)
 	struct hda_jack_tbl *jack;
 
 	for (jack = codec->jacktbl; jack; jack = jack->next)
-		if (jack->nid)
+		if (jack->nid && !jack->block_report)
 			jack->jack_dirty = 1;
 }
 EXPORT_SYMBOL_GPL(snd_hda_jack_set_dirty_all);
@@ -774,7 +774,8 @@ void snd_hda_jack_poll_all(struct hda_codec *codec)
 
 	for (jack = codec->jacktbl; jack; jack = jack->next) {
 		unsigned int old_sense;
-		if (!jack->nid || !jack->jack_dirty || jack->phantom_jack)
+		if (!jack->nid || !jack->jack_dirty || jack->phantom_jack ||
+		    jack->block_report)
 			continue;
 		old_sense = get_jack_plug_state(jack->pin_sense);
 		jack_detect_update(codec, jack);
-- 
2.39.5

