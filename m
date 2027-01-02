Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798889709;
	b=Bu4hPghqMJ66FvAl2CCjYHSOPPzfq5IujKWo4goT3QmsVF5C5lxcr2xFVFX6gfpeUeRH
	 14KzKIMZzqAbl78SHMxIxyJFNFBhTSocN0Q2hH36GBQInIci1PQjVzr7PpqdhLc8z4g27
	 dn0UjjT7RUhaxqXjdq0TarTr9Hmr0583yXW5sQOt1ng+dcolxai5DET0ng0Zfry5OB8WE
	 fEwlR4vM4kc+cAt3yqiZ1m2s8pJdgwzJ9iS12tQIPtaejQIy/R0HffHJsTbzOxIvgA8pH
	 d4ibn9OTFWUP4QizhB8rFPe+xMVHQJ301gl10pK3xXfG/o2w84bVjGXDWq9N+cP6yzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798889709;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ksVJAS5KBPgmW3MQTae+AWHioa+SruFqgxKIR0tRbD8=;
	b=nN7TtnwbM/TgZn0w2w0cakQTZdCh3XP1Rnei8WaXIBWDV2N3UD6O0ETd04f8Sfp3uPoz
	 8uGEL7YDrDz9/cqaVTM/o63NKbosFzxmYACVm4HxY3//GlDcnclg3EfBA3GCTfl2Lx+pW
	 4a4H7rl/0qi6bfGlFAk5WCIWnqRteV4kNVkpYkiihqGxl3bNwed/lEZimf1+Y8xy6me9S
	 QolS611eeCgm0TTClgFQUSxsvkSmNHMLlUpRRW4uWg8HipXmuaOK+zAC2+Sh0U1vjteLv
	 t+z4NmhNoIyBN/0nXi9OVJ9+D9qmoeZ+mk6lg81FPCD9AcIz+2Wkxpl47x/XyTmcevA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="IYC/49Wv";
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6D11606A31F
	for <linux-sound@vger.kernel.org>; Sat,  2 Jan 2027 11:35:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6D11606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IYC/49Wv
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38ab8092b33so14001050eec.1
        for <linux-sound@vger.kernel.org>; Sat, 02 Jan 2027 03:35:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798889708; x=1799494508; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ksVJAS5KBPgmW3MQTae+AWHioa+SruFqgxKIR0tRbD8=;
        b=IYC/49WvF3YjwW2Ztfa5kLfY7QwXsAm4OeCar/fHHTnFfBbbJaR8d6m9e3BeVzTN6p
         IC+y2AC39ZrWF75RFIYVK8jgIDFDK4lk78Xdy1mfMKjW/Eyroh5e8Pg4A+AWB+FTZfM6
         Cnc+OmUHuExcszl6kwZ3mP4FWuVcAGs3jwJzQ5sUHLUEzr5ekxQHrAZUGxaWRQ3vkfJv
         GdSL2/ibkKr9acUPqv6jbVtR28lTHAKPu5nQ4C9sr+DVx3M9ZTwmlYWCjrc6WuUGhia1
         jmDWpW7nI/8DFQ/IHhv44E6AWsn/tVmsNR2dhJ2QnH9JQRTkyVKUWUsir1z32BN01QjT
         /68w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798889708; x=1799494508;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ksVJAS5KBPgmW3MQTae+AWHioa+SruFqgxKIR0tRbD8=;
        b=kIExQdkjcM931BYh3lplhpD9PKkVptiUsb1YV11kVZYKStNCLESdXo6wDeWeXkoPr0
         fGars3mIXDqjGG8zFQbp/DmVWS8jIf/VHw5lEI/KGlsnr08bESZf919MYSQk2ChBdteJ
         BVMlEsNCUoWwqevbqT86mjJ3PeTFYLDju1Lh+Un2qQJvjQpAwrkk05KG3gZxIoYZh8zS
         7YeArpDQpZOAFE1i0I1CUXeAkR9L2xFN+ynqT1nN1QoEFwTNHvEyyvI6VqH0KErl/yz4
         jxwl/AwcoeeLDUBmY/hskH91wTsAC7nVjLyYDj9DJ6Q7Ot4wmmvRNFuqOaU3CT5LTp0m
         Pa0w==
X-Forwarded-Encrypted: i=1; AL+hErFFzPZQYt6KJLHw7DsbrQ0dXikaaXWYyQ3vg/BH+cmS8QQg87Jr81MCrzUwcH0fg9cICSC0OJk/4d77eg==@vger.kernel.org
X-Gm-Message-State: AB4q+uF4ttveGXJZIyQU2mwb5ktf6Zocp7w7zSxfgXboFXNT8xaoq7MJ
	EcFMrBmYN2lPbhtED7XGRMyciCEOuNI10wcferz6p3ymdxtvtVrHKhW0
X-Gm-Gg: AZFdTZeLmAYCkRGEd/V0eCaq0h2EMN2DhiJbHwtRiz5/tARHFxqn2tdMtqr6KfK6olB
	Z+u1WTmY/BFHb50AYB/C7vB3ZEW2f5Y2U6eeciCrcEcSptiznhB9ShHPp/CfjuMd3MquE+IiEVS
	nzT0k2YPvu86tzihnWuviBOBPfrHFhldLPmNFaSqe3CIQf8noWp28jhBbe7Emej7oH9xda4MAen
	lNXYslYPTx5njLo+qAz5ir4uvxu43ggqNeDo6kmEIL1kONVDACU75/NZUc5HpQVg8AQA6eEq+OP
	Kux0uEqm67O42fsOdqY5v/Ey8H0BCAbsGIpogE4PN4X9kYEFHDecNZdQiVP1TY2WbDAQOFAXw6x
	cY/x/3HWuII26yIuDjLEo4mvfE89pxj7QAGyMtHraLL7Cz8lPyiSA9I7MVKfcyNvh8BiIx8mGzj
	oNu2PlDMtZUEopqJ3eVkk3bkRGkoqnzMrhwkIWWypARmtcByvyOlq9gIj95Oj0npzIjREJ+Vks8
	OkYqIxHUMJeC34s+RXe+G8WSqSG2K0+AQUDPYzFrT1BVwjKOKK2Tr8ZsQRBOVKF5aY/qszl1J9M
	VRe9D+A2UyD0pbH3KGVJsChgG/R1l9HXz6TmbcC7OlCtt1BwDIjTdfUJrTu1vrVQXu5d7wEu5ub
	nTcsj8PMS97L+XKVf7DAQ9vbDu1VrgoXShbIb/cS2bAzFL/Ux/7KCux8WFpJBQiq8
X-Received: by 2002:a05:7300:d70b:b0:38a:a854:b707 with SMTP id 5a478bee46e88-38b2787b7edmr50117063eec.9.1798889708002;
        Sat, 02 Jan 2027 03:35:08 -0800 (PST)
Received: from localhost.localdomain ([168.181.48.136])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d1d542840sm87926368eec.20.2027.01.02.03.35.04
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 02 Jan 2027 03:35:07 -0800 (PST)
From: Miguel Sobral Teixeira <mest2011mest@gmail.com>
To: Mark Brown <broonie@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>
Cc: Ryan Lee <ryans.lee@maximintegrated.com>,
	Franco Ortiz <franqitto@gmail.com>,
	Alexey Minnekhanov <alexeymin@minlexx.ru>,
	linux-sound@vger.kernel.org,
	devicetree@vger.kernel.org,
	Miguel Sobral Teixeira <mest2011mest@gmail.com>
Subject: [PATCH v2 2/5] ASoC: max98927: add the chip type to the match data
Date: Sat,  2 Jan 2027 08:34:51 -0300
Message-ID: <20270102113454.56170-3-mest2011mest@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20270102113454.56170-1-mest2011mest@gmail.com>
References: <20270102113454.56170-1-mest2011mest@gmail.com>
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

Put a chip type in the OF, I2C and ACPI match tables and read it with
i2c_get_match_data(), so that the driver can tell variants apart. The
enum starts at 1, so a missing match is not mistaken for a valid type.

No functional change.

Signed-off-by: Miguel Sobral Teixeira <mest2011mest@gmail.com>
---
 sound/soc/codecs/max98927.c | 11 ++++++++---
 sound/soc/codecs/max98927.h |  5 +++++
 2 files changed, 13 insertions(+), 3 deletions(-)

diff --git a/sound/soc/codecs/max98927.c b/sound/soc/codecs/max98927.c
index 5a753500c..e3a841a43 100644
--- a/sound/soc/codecs/max98927.c
+++ b/sound/soc/codecs/max98927.c
@@ -825,6 +825,11 @@ static int max98927_i2c_probe(struct i2c_client *i2c)
 	}
 	i2c_set_clientdata(i2c, max98927);
 
+	max98927->type = (uintptr_t)i2c_get_match_data(i2c);
+	if (!max98927->type)
+		return dev_err_probe(&i2c->dev, -EINVAL,
+				     "Unknown device type\n");
+
 	/* update interleave mode info */
 	if (of_property_read_bool(i2c->dev.of_node, "maxim,interleave-mode")) {
 		max98927->interleave_mode = true;
@@ -889,7 +894,7 @@ static void max98927_i2c_remove(struct i2c_client *i2c)
 }
 
 static const struct i2c_device_id max98927_i2c_id[] = {
-	{ .name = "max98927" },
+	{ .name = "max98927", .driver_data = MAX98927 },
 	{ }
 };
 
@@ -897,7 +902,7 @@ MODULE_DEVICE_TABLE(i2c, max98927_i2c_id);
 
 #if defined(CONFIG_OF)
 static const struct of_device_id max98927_of_match[] = {
-	{ .compatible = "maxim,max98927", },
+	{ .compatible = "maxim,max98927", .data = (void *)MAX98927 },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, max98927_of_match);
@@ -905,7 +910,7 @@ MODULE_DEVICE_TABLE(of, max98927_of_match);
 
 #ifdef CONFIG_ACPI
 static const struct acpi_device_id max98927_acpi_match[] = {
-	{ "MX98927", 0 },
+	{ "MX98927", MAX98927 },
 	{},
 };
 MODULE_DEVICE_TABLE(acpi, max98927_acpi_match);
diff --git a/sound/soc/codecs/max98927.h b/sound/soc/codecs/max98927.h
index 2353910f5..ca0f9d9f0 100644
--- a/sound/soc/codecs/max98927.h
+++ b/sound/soc/codecs/max98927.h
@@ -251,8 +251,13 @@
 /* MAX98927_R00FF_GLOBAL_SHDN */
 #define MAX98927_GLOBAL_EN_MASK (0x1 << 0)
 
+enum max98927_type {
+	MAX98927 = 1,
+};
+
 struct max98927_priv {
 	struct regmap *regmap;
+	enum max98927_type type;
 	struct snd_soc_component *component;
 	struct max98927_pdata *pdata;
 	struct gpio_desc *reset_gpio; 
-- 
2.43.0

