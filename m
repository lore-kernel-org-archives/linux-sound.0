Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796605409;
	b=OYB7diokaB+PNoWUeqvaTrKwNJyNYlbEJQg6YG3gbZln4CgIIB9f++3rk1mlCPye0xdu
	 7wZHMHm0b6Iw5FLuVnR8xMw7sP5f98AjPlAclXJMKya7Mb0kK6ABjXxlz2XUq8pNYYvbC
	 6IkAnt3SpanM/OTqbG3h/cJzL2wnCTefh4KgpBzhb9iBwqqkmM9uNqX8SJ3jKNRjJfuq4
	 UssraLfMEZHxixhEWaT8cFELWB6KtyBzyVs7qksFrT4ze62w4GMiAGZ2iOPIPosLzpf7v
	 PDphB+i4hiFmfJ8HwLiiz39ysBCHH2/Kv1iyJpoPwxU/inCu1sLdlsCJ28DIcswt2Iw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796605409;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=aCysqtCV4lMvRDox4p2sjLO7PgJsiJor1QL/SSd97NU=;
	b=Xa0wW0GoiXnw0h6Gpm9RF02v/ejSGWo1ah+a949gAekfq8GPQx6ZG1SoHExhRUT/6Ssa
	 pkK+gJv4iFNCpuxDZG5Z0xnZ+3Je4LUtHhgWlHTY76qF1dhVc/zOcwNc3MGtlban+3rHO
	 Vkf+PVVQDFYeaIfqUFyfOCJDHZYGm76vaKbL2FKsSbmUVZPqs7sMSPoCitkcrdc+iJ/bn
	 3kGFxsNo73vCW+L0TVC0rstvSOgSyiRdBQQCevvJKHEQUKPD61ADcfMmEFEPQ/6jYqyNJ
	 Y/EL3lflqsyhyNuykFeEvCdl0BqjRH9uqWg3f3yHEZRX8rr0XMStUHGvIoEQK8r1ADw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jpt6gyOr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C170606A31F;
	Mon,  7 Dec 2026 01:03:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jpt6gyOr
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796605408;
	b=1s0LOn4B8L/WW/ihsSiUrB3OHDhUOT68kuHu1JrSzvYJvKr2NIZu0QaqQgd+Grj6OkO9
	 37/WnSff5KYCuWasrdrk39x/Th277hdioAVdS5luUJIlNOe4n6T/qiANBKH6UbjnkfWjq
	 xmx23H/3jnFVH1KMojFAg3N4mItd7oFWlUtmH4nELVcrS8m+F7TxknjL4pS3WZOBt96vK
	 uti9A3k97izkLbrgOpk6QnD7xcg60JHc+wgZc3eCJiWJgt8t0tFkrfJAI4EbhooPqNrvk
	 gyzeA11Zgjt7pZTFT27lxjj5vcynLJGXBpfq+F/YhS77pVDJX2KH8UeJrXd+aLPRkkw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796605408;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=aCysqtCV4lMvRDox4p2sjLO7PgJsiJor1QL/SSd97NU=;
	b=A0FtLNh+WTNQu8IgLfIFN+GHZGqdZVewP2M7c00oJMWnLEMiPSjTtrHJSawYYihk7vyo
	 t0kT2YlFZ8G64MXvmaHjc89Y70FPs/19rEJ3gCNlK7YyO4gDP1dWCZX+PB1NxLj34PMh0
	 vsJv3ZXsxCRqj4tKc1Kut+/+Fia4l+qgpdtDsANQem2bevBLVE22qsuDN/AaZI4lMH6UW
	 sZmCV1X+rXk8auTKiPMXvvJhU2kF9SjQ6jfvk2vlPvDR7R9FJX8djfsKD0s+JrUXap4A1
	 EUmyLlcCmLyAWAI6G65nmuahhjL0sKtMMJsDLJC/iZ7IqiazZQbWYhnHJaBlGaVnPWQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 6CFA61F00936;
	Mon,  7 Dec 2026 01:03:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796605408;
	bh=aCysqtCV4lMvRDox4p2sjLO7PgJsiJor1QL/SSd97NU=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=Jpt6gyOr0WuApomEdxc+bHgaQCYw+JcInN3H4YxDusYnJoaTOh0FYFuvCPGlsjSjO
	 dDVNA1FB+Ux1XdN8lTwxFDLB0Q5LuxOSv/USwIU2m09m6bWZnbgM4fgN7t5RiidT8m
	 hspxDyngbxDpgt1DH97VIyTB7j4q6Q4GFAXrmlkbzdVsKADWMExpNnZgzwFkkhtCY7
	 Ruyp/LPWmK2Kz6vnyLReceewpCaloFp3bqnKzqD7hnIAABKcGLxL5LPr9h7Lu/5S5i
	 Yt251nQHPMvfNwxrf62FqrC7WYhYIErMiSmzWrGO14m5S6U9nnWTtfWREVIpJ1NT4z
	 6N1l0HQGuF6yw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B8F7650A02;
	Mon,  7 Dec 2026 01:03:27 +0000 (UTC)
From: Weidong Wang via B4 Relay <devnull+weidongw.illinois.edu@kernel.org>
Date: Sun, 06 Dec 2026 19:03:28 -0600
Subject: [PATCH] ASoC: SOF: debug: Fix out-of-bounds read in
 sof_dfsentry_read()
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
Message-Id: <20261206-kbug-sof-dfsentry-read-v1-1-fec0a49ff734@illinois.edu>
X-B4-Tracking: v=1; b=H4sIAN8FFmsC/yXMTQqDMBBA4avIrDtgAkbpVUoX+ZnoKMQyo6VFv
 HvTdvkt3jtASZgUrs0BQk9WXkuFuTQQJ19GQk7VYFvrjLEDLmEfUdeMKSuVTd4o5BN2vfGxc60
 LsYcaP4Qyv37j2/1v3cNMcfve4Dw/UsDnynoAAAA=
X-Change-ID: 20261128-kbug-sof-dfsentry-read-571ac5606bc7
To: Mark Brown <broonie@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>, 
 Peter Ujfalusi <peter.ujfalusi@linux.intel.com>, 
 Bard Liao <yung-chuan.liao@linux.intel.com>, 
 Daniel Baluta <daniel.baluta@nxp.com>
Cc: Kai Vehmanen <kai.vehmanen@linux.intel.com>, 
 Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>, 
 Vijendar Mukunda <Vijendar.Mukunda@amd.com>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 Ranjani Sridharan <ranjani.sridharan@linux.intel.com>, 
 sound-open-firmware@alsa-project.org, linux-sound@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Weidong Wang <weidongw@illinois.edu>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796605407; l=2230;
 i=weidongw@illinois.edu; s=20261108; h=from:subject:message-id;
 bh=h6HIYHznWcGiuIlhIbwLNP7Zt1i5dhFAiDtgw8E8EPE=;
 b=IuRVBMDsIHmogOzx5b6ZA5+ACI7qnGAoiSOnEOICHhBY/9SqSA/SD4U6rB6Y2n2mJW3TKt9P6
 6oSz0DexdvhDB1rFPQa73BmZ0Gg9I0pyhUzsbTRBh+xcrc9fY83tGae
X-Developer-Key: i=weidongw@illinois.edu; a=ed25519;
 pk=DR2S1xPEa5sELrWPfOpvUphJQ2VHC+MDc/wJavE/ifg=
X-Endpoint-Received: by B4 Relay for weidongw@illinois.edu/20261108 with
 auth_id=1449
X-Original-From: Weidong Wang <weidongw@illinois.edu>
Reply-To: weidongw@illinois.edu
Content-Transfer-Encoding: 7bit

From: Weidong Wang <weidongw@illinois.edu>

sof_dfsentry_read() aligns the start position down to four bytes and
reads through a buffer of ALIGN(count, 4) bytes. For an unaligned start
an extra u32 is added, but only if pos + size + 4 < dfse->size.
Otherwise copy_to_user() of count bytes from buf + skip can read up to
3 bytes past the kzalloc()ed buffer.

For example, reading 56 bytes at offset 1 of the 60 byte fw_version
entry gives pos = 0 and size = 56. The check 0 + 56 + 4 < 60 fails and
bytes 1..56 of a 56 byte buffer are copied.

Size the buffer as ALIGN(skip + count, 4), capped to the bytes left in
the entry.

Found by a static analysis tool.

Fixes: 86b02f71ccf3 ("ASoC: SOF: Add driver debug support.")
Signed-off-by: Weidong Wang <weidongw@illinois.edu>
---
The fix and the changelog were drafted with AI assistance (Claude Code,
with a second review by OpenAI Codex), then reviewed by the submitter.

Testing:
- Compile-tested on x86_64 (allmodconfig, W=1): sound/soc/sof/debug.o;
  no new warnings.
- checkpatch.pl --strict: no errors or warnings.
---
 sound/soc/sof/debug.c | 16 +++++++---------
 1 file changed, 7 insertions(+), 9 deletions(-)

diff --git a/sound/soc/sof/debug.c b/sound/soc/sof/debug.c
index c648b9b22d4d..ee4c77577378 100644
--- a/sound/soc/sof/debug.c
+++ b/sound/soc/sof/debug.c
@@ -44,15 +44,13 @@ static ssize_t sof_dfsentry_read(struct file *file, char __user *buffer,
 	/* align io read start to u32 multiple */
 	pos = ALIGN_DOWN(pos, 4);
 
-	/* intermediate buffer size must be u32 multiple */
-	size = ALIGN(count, 4);
-
-	/* if start position is unaligned, read extra u32 */
-	if (unlikely(pos != *ppos)) {
-		skip = *ppos - pos;
-		if (pos + size + 4 < dfse->size)
-			size += 4;
-	}
+	/* bytes to skip in the intermediate buffer if start is unaligned */
+	skip = *ppos - pos;
+
+	/* read u32 multiples, but never beyond the end of the entry */
+	size = ALIGN(skip + count, 4);
+	if (size > dfse->size - pos)
+		size = dfse->size - pos;
 
 	buf = kzalloc(size, GFP_KERNEL);
 	if (!buf)

---
base-commit: b0d43948d45bef795e4769b88179ba598382bc4f
change-id: 20261128-kbug-sof-dfsentry-read-571ac5606bc7

Best regards,
--  
Weidong Wang <weidongw@illinois.edu>


