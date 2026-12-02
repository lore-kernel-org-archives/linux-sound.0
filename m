Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.6.134.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796185419;
	b=Oa6zJPFI9N3qG60PCHHA0RAvnw+Tph12dde0pdL02NUM2kXb9DpBqkfl5HSZtk4ta8Ln
	 RO7D/MNCy1TBgQZgxZCONNEAXH7UdTx2Uw2gnX6Y0/cNqJnXxdSgdsvYYtGNDKT5G+sQS
	 WrSU1Ez0U3zyAt82vVMPga22IOYRCvFuc9OMVkpokEOt41PMTyhBGPLajIY3hznPsTNUP
	 cMTjpBS3vXe+uduXXCSBe56yPWViNalS+k5lavzmdVh67gbhbLgApu82sTspbBS+fRzWU
	 vLOcKpE8tEvfN9LE7v9IQngC3eAooZCVmWXBdtB1A4bFi0NDiRaRW1iOkjZOIg/388w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796185419;
	h=DMARC-Filter:DKIM-Signature:X-SONIC-DKIM-SIGN:X-YMail-OSG:X-Sonic-MF:
	 X-Sonic-ID:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=wG3SU0/VOyTGsFqLCxoqGn5vyGc/P4otSkao7XCQBaI=;
	b=ouHLqHlfM4LljlPF5mdYYu08kq6XzjunKmGqvZuugTvUfFoFJFCbmZbK1e7H01FgWIrO
	 5j870oZg/HrSFGHn/E7BoRTEACy3McEPoHlyfrSZjYj4iDAzLpYaqhHmte13tb+g4Ffjt
	 bHBvjNqWd5vXeHLJLQMsaPL2UIyTyxjoUQJu+WUN3sf0nTSLjZ3KwFy+UsnJMjCpszYkR
	 YcnvBj22h8X1VJpBFY5kOhq7TdVNGBxdqgdW3NyjH2C+gL0KEHfdfdL8I/awpIJXZdoBj
	 MecdIWyYXjYCz2VmqUPCS/B9orNmYNQb6x+aB7b3Q81wdeDmRsqj11BrZprP1WWXgxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yahoo.com;
	spf=pass smtp.mailfrom=yahoo.com;
	dkim=pass header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=KZNtppqI;
	arc=none smtp.remote-ip=74.6.134.42
Received: from sonic307-3.consmr.mail.bf2.yahoo.com (sonic307-3.consmr.mail.bf2.yahoo.com [74.6.134.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF05D606A31A
	for <linux-sound@vger.kernel.org>; Wed,  2 Dec 2026 04:23:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF05D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=yahoo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yahoo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=KZNtppqI
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048; t=1796185418; bh=wG3SU0/VOyTGsFqLCxoqGn5vyGc/P4otSkao7XCQBaI=; h=From:To:Cc:Subject:Date:In-Reply-To:References:From:Subject:Reply-To:Content-Type; b=KZNtppqIjFeptl/8X0HSqWB3PcVVphJTjIp28wdy2pmhqtEzgrOcRbjCN08czXo5qzMoEhpOXDlTUbINll8CrLZd7l12oFSFUkFVZaKJ3oTalUrdVlRZWeV8UUJt8QVw13vgd3R91AGOGp1HSQ+q7I9ee6vKDGPzQNHoFfnYsTzEPexjM4HhC1++Al99FbtHJV2ehvq5SeHK+5nktw5D++F2krTXOBiIex8I1fmlcFpzt76yVvPqi9p/FxTkm34VBZs5JjBbau+R09HQ3iuKAuSN1Kr+7YOiZJEO0mlHct8VE/bMA4fbU0qBuThD+SZVX5b2q46F3n/uuXzRkyABGw==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048; t=1796185418; bh=RRfML6Qaus2ituAvc9XON10XpBJLgH48eJP3epjW7E1=; h=X-Sonic-MF:From:To:Subject:Date:From:Subject; b=kxzl8FoktFKBCOMKMBotevY7hjBUo5l7k+7D69JrcmQ6NvB8rR+bI4tprkwPl3MXRq+vpnnUFuQ1mVYadVd2Rw7IAFA2mX3nmFcpsPTA98DUoIzVKTBI0wOxV+QTBkG+id9AdtG8Bzg6fuGGprXo+8l/plQ2nm7L2DT9etnEXEi+D7qXD542H/NPEtpN9KVSURPJ/2+8X//1RgTkTU+si2r3+XRq+ABFDREQB4friqhrLq73aUPQdLe3vNFhzmSdh741sFWkj8EWF603wWWBgcbOy7iex7GUpWR8/27H65B9YDO3swRgjmOcFKJGUMLH8TJ8THXYwaOx7ObKMoLGNw==
X-YMail-OSG: lfxhxnMVM1ml_ut4kOLVi4naRIBj5a_Po70a0B8.NJh7QRf3w8eOaIpKEri6bv6
 AakYR04GGtIo2gO2Q1MNQhAWtk5ePeDx1_jhMU8xPRkVkKr.e6ziwtiUXK__JQn8tu9jrTFque5H
 GiZJNKK_HzhZGlhQd6z7IvomdzZ.7UYNtcu9cNOXoDlnxG5pAk7JSA9JSjiEF8TrwBMzdXufxc2k
 rqCOLl2MjlbglTUqm5q_UbJk33qPJb2OCaYQBDcU8Ykz5JP_42JP8Zj8EPQcm2GGP_K2L0kxM6ur
 I8kySUMsu7iV9YuUDwyGtYU47c_fKeaMDE6J1IfxE.G.KP2xcpS6sWU8muDe7WuS7KUUfDR3uaU_
 kR9BrZUb0fq7yrsg5UoDYLH0paCX1P..5v.35_RgCBAnQijw0AA8ex3S4_CBHtlppLQB3Pd8bpeu
 eEmS4IVrG0p8r9I0pfKJD0oBotMlJSXizMnXG0F0dB2hY2Q1g_IVO9wGZsRtVSQZEjnSNecZ7wE3
 TnznAoSR2fqXNGLqptvR_6OWKQlnik.Tj46DWUlbLjxEbCJhrDauhEZ1kUShN6Mr019qR6nrKj3y
 lVjv9z4YE0fdxu0Syjteb_3YZ8S1U_mTvzmaJm_ZDe4u7p0.716Q8bwEAmLvlOXvOVR5IUsL2Oon
 VvkBfjwdIbj9uP0CDv3i3Sp1clxvZMrsoG3hJU9G8R0sOMuWyitL.gw1BpKUwDx9fE._apf4jUdd
 3Yk80e5vv.pvBkO1sz.lWJcV_nGtXcP4L5IkR4SeZCcjt60x4KS1pwJFdrPWaVD2yXH4kTwwgnSa
 E0zCzgrOtwUraZSc4xaA7FpHtwyrlqIUTEVz8ACc4arYpyoQyBn2kzbS8fAX.1J_Z8aG3pB2fhly
 _w0a4wGTqDy1ip7Q6TMHiuLHxIUfCtpX6fgJR.s2inMOD7yMC0B_7lWduU_4mSUleA.7JOfXFZmA
 RCsa.1n8V33nYgoMgFp_OBvXHKAXcmhCLn23lHtMlAjLGoAmCW4WtPbaslaK1DB2PVn7ZLYFxZxr
 bCXu.4OvDbHCtKnkrr_mNEGZYOWFMXpgXp3Lf6SIviINQxt94ANQvL30QA7JAsQkvmLOZXbAS1wm
 SyMIRhEggoHdUvCLLZqKeljAds4PxH6eOqBpTILqdxH_Zq2fUH0bzysvQ471ENyt_dCw3v6OV7DR
 XsMP1u_LdWwdSTxaU3dfyjArjJerR8jIlGdPYOGNDkzyEG9Fl54Ow0QwyYWtwz3_hszFSd0Q2wwM
 bzAdkiCya.Jt0KaldEZDweGqXL95vYkMqre0CONgMXgvRIToGqyOqUYZVGNBaVCl5LNn3u01Xa9Z
 JIGjNvaHXKPtzAWXymfnojZ5YTNeZt6fxUJnRvrygIcya_wUslPi_qTDahyzF5Lx9Abelwomvdbb
 clIBYIsY27lU8GIw2KL5M5Sq2uO7Vb6XjdzWSnrG2rW_MYm2lqwhnRrmrM.7m4NoTe4_OpTZvLmM
 zjxrP2zCXQAJM0xX3DwIyT5.1zPBcNYN_OnoggmBD2147JPSj_NYx67bKwWL1F8yENWLEdtf1Lra
 IzA.bGJ7ryQFWGHMf9bXV_9sw2zwtzidzm5SU8qZoWrqhzGvHwMu79NvxtLHRnkuBSyt.5VlO6uE
 T4iNgC3p7M.8HCAMa4xlvZMIB5xGOW2vSAVDX4MTIKEG74TDxTAXggbte5BCFmAGwOH3ja38M414
 xVfJ2Z1sMOK.80dwVfyI3svWGt5kDV4FPCCl6wHVheuEKUloGPCW5iI9.XBhTbQDky_ECMO3b97c
 gayMzDA78ZGGs706UU9X6_6ygdv3whEjmCpOYiHc2jjwIRkqBmK1CO_PHgh_9A3pnAwDAD4WypZQ
 UCLkGxC01VrheMvdhWW3OGxR3_sOI4MoG12lAl_LoKEEVyaZAHdX6OelWhm9RYDbwR9UpRszjkSF
 LTJAu1_JOqlQw0r4snbvw.BMgRPaqtdKB5NYs4Z.qy7Pu_kaI1mSOotmYtu11jDT36x6Nqp5hZNC
 1SepYo4npjKFzbwPdDWdWqXK3K8MaxF9BVo1..iDTULSG2oAgH2nQOLlvByioRRBIIUw0QzSTEi4
 s7zT19wfzk7XFuIS7Pc5uqDn420qRRQq1RzY1Qyee.mdeN0Tqz9fC92qzWXC3FN0yVWzffGQPW6O
 PoD01xqMOQDtSGS6HEKn2U5KucWdtzwvlXtKJj_E6Esbnx.zB4I5W.UjRsVUN0acwvh3aKHh0AA5
 H9ynIqMPBnrJE9d5WbsdH3eO4kpL4Dz_4HEt3S6gUR_sAAU7c1lSQoKCWQqwFF42OTdZm.qzafTd
 wfI9brzq37.vKSzSxNUM-
X-Sonic-MF: <miles.ramage@yahoo.com>
X-Sonic-ID: ca6a5915-a44e-486e-b848-66dda1adca75
Received: from sonic.gate.mail.ne1.yahoo.com by sonic307.consmr.mail.bf2.yahoo.com with HTTP; Wed, 2 Dec 2026 04:23:38 +0000
Received: by hermes--production-ne1-768f77cf86-d49lr (Yahoo Inc. Hermes SMTP Server) with ESMTPA ID b4832c03f7603fc3738aaf23d9537159;
          Wed, 02 Dec 2026 04:23:33 +0000 (UTC)
From: Miles Ramage <miles.ramage@yahoo.com>
To: Nicholas Johnson <nicholas.johnson-opensource@outlook.com.au>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jamie Steele <steele.jamie1991@gmail.com>,
	Miles Ramage <miles.ramage@yahoo.com>
Subject: [RFC PATCH 2/5] ALSA: quantum: track the device sample rate correctly
Date: Tue,  1 Dec 2026 22:22:28 -0600
Message-ID: <20261202042231.42930-3-miles.ramage@yahoo.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202042231.42930-1-miles.ramage@yahoo.com>
References: <59ad0f62-dd4c-4d42-b50a-ab91bf469fb7@gmail.com>
 <20261202042231.42930-1-miles.ramage@yahoo.com>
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

The driver assumes the device starts at 48 kHz, but the device keeps
its rate across driver loads. If it was left at another rate,
quantum_set_sample_rate(chip, 48000) returns early and the device
streams at the wrong rate. Read the clock source and sample rate during
probe, and cache the rate as unknown (zero) if that fails, so the next
hw_params sets it.

The clock-status event (channel 0x32, code 0x33) carries the sample
rate as a wire value, not in Hz. The device sends it after every rate
change, for example "source=0 rate=4" after switching to 96 kHz, and
the driver cached 4 as the rate. Decode it.

Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Miles Ramage <miles.ramage@yahoo.com>
---
 sound/pci/quantum/quantum_main.c | 25 ++++++++++++++++++++++++-
 sound/pci/quantum/quantum_tci.c  |  3 ++-
 2 files changed, 26 insertions(+), 2 deletions(-)

diff --git a/sound/pci/quantum/quantum_main.c b/sound/pci/quantum/quantum_main.c
index 16c81cc..c7c73e8 100644
--- a/sound/pci/quantum/quantum_main.c
+++ b/sound/pci/quantum/quantum_main.c
@@ -113,7 +113,7 @@ static void quantum_device_init(struct quantum_chip *chip)
 	dev_dbg(&chip->pci->dev, "DFU payload size: 0x%08x\n",
 		dfu_payload_size);
 
-	chip->sample_rate = 48000;
+	chip->sample_rate = 0;	/* unknown until read from the device */
 	chip->clock_source = CLK_SOURCE_INTERNAL;
 	chip->powered_on = true;
 }
@@ -552,6 +552,28 @@ void quantum_power_state_changed(struct quantum_chip *chip, bool powered_on)
 	}
 }
 
+/*
+ * The device keeps its clock source and sample rate across driver loads, so
+ * read them rather than assuming the 48 kHz power-on default. Failure is not
+ * fatal: an unknown rate (zero) makes the next hw_params set it explicitly.
+ */
+static void quantum_read_initial_rate(struct quantum_chip *chip)
+{
+	unsigned int source, device_rate, clock_rate;
+
+	if (!quantum_get_clock_source(chip, &source) &&
+	    !quantum_get_sample_rate(chip, &device_rate, &clock_rate)) {
+		chip->sample_rate = device_rate;
+		dev_dbg(&chip->pci->dev,
+			"initial rate %u Hz (clock %u Hz), source %u\n",
+			device_rate, clock_rate, source);
+	} else {
+		chip->sample_rate = 0;
+		dev_warn(&chip->pci->dev,
+			 "could not read the initial sample rate\n");
+	}
+}
+
 /* Device creation */
 
 static int snd_quantum_create(struct snd_card *card, struct pci_dev *pci,
@@ -664,6 +686,7 @@ static int snd_quantum_create(struct snd_card *card, struct pci_dev *pci,
 	if (!ret) {
 		chip->tci_ready = true;
 		chip->tci_initialized = true;
+		quantum_read_initial_rate(chip);
 		err = snd_quantum_pcm_new(chip);
 		if (err) {
 			dev_err(&pci->dev, "PCM creation failed: %d\n", err);
diff --git a/sound/pci/quantum/quantum_tci.c b/sound/pci/quantum/quantum_tci.c
index 80dde86..ee7d6e7 100644
--- a/sound/pci/quantum/quantum_tci.c
+++ b/sound/pci/quantum/quantum_tci.c
@@ -173,7 +173,8 @@ void quantum_process_rx_messages(struct quantum_chip *chip)
 						"clock event: source=%u rate=%u\n",
 						wire_cs - 1, sr);
 					chip->clock_source = wire_cs - 1;
-					chip->sample_rate = sr;
+					/* The rate is a wire value, not Hz. */
+					chip->sample_rate = quantum_wire_to_rate(sr);
 				}
 				break;
 
-- 
2.56.1

