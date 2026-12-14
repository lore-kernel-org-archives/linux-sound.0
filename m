Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797219457;
	b=bAouhKLpxPd+Ic8J8icTTznFH2CiQoBBBNhYq8BAByzfT3jGS6skZho6ZEGSzt5g8A47
	 2ZCN5ReLs9Rs7zMfQHqe59CAY/3LzgXTyiPVIwkj3xW8xGvsryVd8qCXQJSYjLEgC/hnN
	 zkqk1AJKEVkoS8mVNAxs6YNyYNhqdLuNylRly3wGCZ13zIf4xrwFvu6tLuxrrXsGgG1jj
	 en8aIGqCgVC2yiAdqgwHa07Ocm7/V5TJwvGT2sUAX6dBQyAmf61fU1OnSM2OFzwIU6j+6
	 30OTDpswlkOOvFBNKH/P7el452qh0OS/rdFLFfedkO4X/sXNsvsJ4IHq6mp2HBX975Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797219457;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received;
	bh=0HR8ZUDfLpLggcqe0wdKXyimz2AjGkADVgk6/6b3gDs=;
	b=Hw6v7WadWHfhNfWY76z+9Ol18RIV9oOUpbIHYzOO6pojsoR9NC7QOySvkZ/VrUy450Di
	 dX4UKdg3t9wu/yRzbMG2i2tXFyHFJwAVR+a06A5YBK9kfXypl/4lhjmVBt4yq1ps1GkcR
	 9nOvONmpkZFrIY3Z/88f0J2NWUgQiqQVWc/y6P6htsj63o7VLhdj/6Fih786+b7TU7tsO
	 UYEBwj2eaCBbfmOWF6iJrxqZsGRMuV63/4cXt+OIVZrpqfMmb6PSgfRrkpXpIVEKP6/Z0
	 mnobkhNYn7Tq47CawGdaIDNz7P7ZMmZnaifrHup1BEKjIfHIIeCUNm759tf+8Ug9HRA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=korg header.b=pg+HDU6N;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7891F606A327;
	Mon, 14 Dec 2026 03:37:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=korg header.b=pg+HDU6N
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797219457;
	b=RxaZk686CnHG4ZurawxWUPvirEdaHvcD9jtWuJk6GWhdGJ16Kzmw4QcdhJsSWqB+hw0Q
	 aontNlxlUN4Xyd96GGtxJlBBPqXOgWEmrvfFcOZtOnL5iXs0wYTNi3RNVkOTzfaZ0cGii
	 ZKC4lf4z9Ew9On/0sa68BXUwp51G3Gxt4fX5Am3Qd3Wq3rnNCWHTNlcmx0d0ICdTXgilI
	 xMNhcCJBjFr6BVFt7uyxL5mn2JLYeClW9Z+2BLvpcbKKUG11C6BW9J906z+fxO1iTP3a3
	 m4onVKQ3NrqH9RcJ4UrQk6DSnvKWXgQRFIV4TarAYgMYZGhOrr+DtvvECyJ1aMJyJpA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797219457;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received;
	bh=0HR8ZUDfLpLggcqe0wdKXyimz2AjGkADVgk6/6b3gDs=;
	b=C9iR8E4n+Oww5dzHESmYXf0TdAtjeT81m8a5IZzQL98jcECNYXwdhWNjewiiHuXpCw4J
	 wr+Lo+hhqTuZmCVuvs+g+nrPS2IJoJm0w1zl7ZBjNl4vFnxU7BM+4/VgQX0uh4kZ5zvKM
	 6skl9p6qkY0POghmuysPn0wSNC1wXjOY49F/qfKqbgWrPBFbZYrX2ZhWgYjt3OflsRAqW
	 IPsJ+lLWlELLzZH19bKFUAZ7voCLfo4Me33YXQVDm8O5SOEDfWDQEWO5HYzJxvQTbqm4n
	 DuW34bYQH4MP34Pt9ViSRMZ9Nkduc+LV7gMnCtU+WtZVakqMf8xfLysq/IlsjReqhzw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3D7521F00936;
	Mon, 14 Dec 2026 03:37:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.dev; s=korg;
	t=1797219457; bh=0HR8ZUDfLpLggcqe0wdKXyimz2AjGkADVgk6/6b3gDs=;
	h=From:Subject:Date:To:Cc;
	b=pg+HDU6NwmP2qXhU1wV3/21bZqmVLVe6sTUiKjXq2EzAzrXwoMx8QjCADOwt7kuu7
	 qQrr0RGAi168MlizAd9MlZKF87YAw6LjeXN6ejvWdqmqkN0ViV43/IyjczOcHJ8GJe
	 FqCzMxK3mONk6+kc0dg5tnECsbhOvWhwbCYa5ilE=
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8EEC0538F5;
	Mon, 14 Dec 2026 03:37:35 +0000 (UTC)
From: Cryolitia PukNgae <cryolitia.pukngae@linux.dev>
Subject: [PATCH v4 0/4] ALSA: usb-audio: allow user-defined mixer volume
 ranges
Date: Mon, 14 Dec 2026 11:37:30 +0800
Message-Id: <20261214-sound-rfc-v4-0-80db4d88122d@linux.dev>
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/23NTQ7CIBAF4KsY1mJggIa68h7GRfmzGNMaaElN0
 7sLdUOMyzd535sVRRu8jeh8WFGwyUc/Djnw4wHpvhvuFnuTMwICDQXS4jjOg8HBaSwApNOEKcE
 Jyv1XsM4v+9b19s1xVg+rpzJQGr2P0xje+7NES+/fbqKYYNNJsJKD6Zi4PP0wLydjEyq7CSpJS
 S0hy5aLfJcASrlfyWpJa8mypEqCI5y7pjW13LbtA82M0g8oAQAA
X-Change-ID: 20261209-sound-rfc-5228fc03b540
To: Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-doc@vger.kernel.org, Chris Chiu <chris.chiu@canonical.com>, 
 zhanjun@uniontech.com, kernel@uniontech.com, 
 =?utf-8?q?=C3=89tienne_Robert?= <etiennerobert33@gmail.com>, 
 Cryolitia PukNgae <cryolitia.pukngae@linux.dev>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797219453; l=4431;
 i=cryolitia.pukngae@linux.dev; s=20260401; h=from:subject:message-id;
 bh=YS7k3fxo3sPlUSwNMDEp34501pymY126+Jbh77qDwPE=;
 b=icEI6LoonXx+nO127iksOUdC+lsD9Oo0DwNrJmql6ERYANZQXaHSm1U6/52Y2fcT5bhmw+jck
 2ZxoEwW+RhAA4abPhptjGUPpoEDBAsLmgdxE43EwOfqYK5b/n3rQMLF
X-Developer-Key: i=cryolitia.pukngae@linux.dev; a=ed25519;
 pk=kF6wBkp7j9167keuk8Q9RvPgMRPuHlJztbLy0vbJ3K0=
X-Endpoint-Received: by B4 Relay for cryolitia.pukngae@linux.dev/20260401
 with auth_id=712

Some USB audio devices mute the output over part of their reported
volume range, as discussed for the ECHO-A quirk [1]. This series lets
users determine a usable minimum without rebuilding the driver and
provides a table for incorporating the resulting quirks.

Following the v2 feedback, the device-specific range table and the
remaining special range quirks are kept in quirk/mixers/range.c. The
generic matching and range application stay in mixer.c. The table
can set min, max and res, and retains existing name-based matches
using glob patterns. The ECHO-A entry demonstrates an interface/unit
match for a quirk reported through the module parameter.

The read-only mixer_range module parameter accepts a comma-separated
list of VID:PID:IFACE:UNIT:min=VALUE entries. For example:

    snd_usb_audio.mixer_range=3302:12c5:0:16:min=-14464

The rules are applied after the special quirks and static table.
Only minimum overrides for ordinary Feature Unit volume controls
with standard dB reporting and a range available at probe are
supported. Device-specific dB/TLV and minimum-mute quirks remain
untouched. The usbmixer proc file also reports the resolution.

The ESS Technology Asus USB DAC (0495:3042) stays in the special
quirk handler, which derives the minimum from the reported value.

The USB audio driver builds with the Arch Linux kernel configuration.
The v2 parameter was tested on an ECHO-A. Offline tests compare the
migrated range quirks with the original driver and check the dB
bounds after user overrides.

Codex (GPT-6.2) assisted with the implementation, documentation,
commit messages, test harness and revisions based on review feedback.

[1] https://lore.kernel.org/all/20261208-sound-v1-1-07249d6ccc40@linux.dev/

Signed-off-by: Cryolitia PukNgae <cryolitia.pukngae@linux.dev>
---
Changes in v4:
- Preserve the ESS ASUS DAC minimum calculation in the special quirk
  handler, as suggested by Sashiko.
  https://lore.kernel.org/all/sashiko-outbox-262542@kernel.org/
- Link to v3: https://patch.msgid.link/20261211-sound-rfc-v3-0-1b82f044f69d@linux.dev

Changes in v3:
- Move the static range table and special range quirks to
  quirk/mixers/range.c.
- Declare the cleanup variable at allocation.
- Recompute both dB bounds after a user override.
- Link to v2: https://patch.msgid.link/20261210-sound-rfc-v2-0-945612822bbf@linux.dev

Changes in v2:
- Hold the mixer mutex while dumping controls in procfs.
- Use a string module parameter and parse it when creating the mixer.
- Require four-digit VID and PID fields with optional 0x prefixes.
- Restrict the override to Feature Unit controls explicitly.
- Convert fixed range corrections into a static table using glob name
  patterns, leaving the conditional quirk in volume_control_quirks().
- Add ID-based range matching and show it with the ECHO-A quirk.
- Apply special quirks before the static table and user rules; limit
  user overrides to standard dB controls with ranges available at probe.
- Describe tool usage in the cover letter instead of using Assisted-by
  trailers.
- Link to v1: https://patch.msgid.link/20261209-sound-rfc-v1-0-da82e842da35@linux.dev

To: Jaroslav Kysela <perex@perex.cz>
To: Takashi Iwai <tiwai@suse.com>
To: Jonathan Corbet <corbet@lwn.net>
To: Shuah Khan <skhan@linuxfoundation.org>
To: Randy Dunlap <rdunlap@infradead.org>
Cc: linux-sound@vger.kernel.org
Cc: linux-kernel@vger.kernel.org
Cc: linux-doc@vger.kernel.org

---
Cryolitia PukNgae (4):
      ALSA: usb-audio: report mixer resolution in procfs
      ALSA: usb-audio: move fixed mixer range quirks into a table
      ALSA: usb-audio: allow overriding mixer volume minima
      ALSA: docs: document the mixer_range USB audio parameter

 Documentation/sound/alsa-configuration.rst |  32 ++
 sound/usb/Kconfig                          |   1 +
 sound/usb/Makefile                         |   1 +
 sound/usb/mixer.c                          | 487 +++++++++++++++++++----------
 sound/usb/mixer.h                          |  24 ++
 sound/usb/mixer_quirks.h                   |   6 +
 sound/usb/quirk/mixers/range.c             | 188 +++++++++++
 7 files changed, 568 insertions(+), 171 deletions(-)
---
base-commit: e5f6eae012fbc6139c1919eaa0451c12347597ee
change-id: 20261209-sound-rfc-5228fc03b540

Best regards,
--  
Cryolitia PukNgae <cryolitia.pukngae@linux.dev>


