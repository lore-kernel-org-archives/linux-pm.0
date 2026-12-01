Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.17.22
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796135831;
	b=HwxlI9QSoYYCngQJ7/kJ6DmWRS0Y4wSc/kMZGnyRbWFRuMfmt4awDreZPyFl+p7t7wN9
	 EODphzubX++u/CI1PM1JN44TVU+bgKcM2hU/BkMjKwdnYcgjffUE3om0eQY1PK6NkY8nf
	 GeNaBDVRzVBBOnKF3r5cUFK5t9luXwc7ORCIdcKs8S05QAM1D1PHLHlpL3/b8IX/EPvHK
	 ViZph3f6EZ/xdRZsjb8M7GZoTcenQ+Yew/y7SfldqUhPZGQUVs16WSv1Wtr1X/1BFFxGu
	 87opDCfDKF1si+7nwyB74IkYXrpudZZlM05Fw2rn3y+g4cSZLtWWJOi/N7Z8A4o8WGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796135831;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:UI-OutboundReport;
	bh=24kDSCsOkal2hX+ZqQiiTisvC57DmQoIXH5NSiHVZvc=;
	b=jYkWxjjB+q/UvS9D4soL1/3wSNEOzzzX6Ymha7DIEZgiFDNnihtgT+/fO9iZfodrUYCm
	 bOhd4hL1cw8X8KsdkRC6n44930CJPkW/qb5v+CsDQCE0Dkj2ohkQVfqq4FubGGefcJzkD
	 pkwRl6Vx5LvIvl30sf9e1Laq5w1r6pnsMAcvE5n4fb1vgV5fNlzr58Ai1B6UeFcdVIVGq
	 ttWoSNvV8T871IPlZyUJ4sHcBSJ44P5Lzua2UGVN03mGCsWQLOQ4ma06cipreuv7qhMl/
	 fcClmmVWbS58FrIV9jI8nEFTwmSkF9H3lnlu7hr+dDkV89w1i0sw/ELMlZk1or+obxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.de;
	spf=pass smtp.mailfrom=gmx.de;
	dkim=pass header.d=gmx.de header.i=w_armin@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=E1qXRMu8;
	arc=none smtp.remote-ip=212.227.17.22
Received: from mout.gmx.net (mout.gmx.net [212.227.17.22])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12F43606A32A
	for <linux-pm@vger.kernel.org>; Tue,  1 Dec 2026 14:37:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12F43606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=w_armin@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=E1qXRMu8
DKIM2-Signature:  i=1; m=1; t=1796135827;
 mf=PFdfQXJtaW5AZ214LmRlPg==;
 rt=PGxpbnV4LXBtQHZnZXIua2VybmVsLm9yZz4=;
 d=gmx.de;
 s=s31663417:rsa-sha256:Cm1gzty8wtX0F9EKz00v65VQfOah
   TaoVCFXAXDlkkrAClaVkw0ksSUHPAr0AwWuYBPKJG8WuBg4Y5PmL2+X6sel5x3biqNJlpiVhFrO
   nnrhTvOVSzB3Jkquc81mqlgF+fv+qT3h2ALrqOJh9KLrdjMFiWRMSrTewYsolNIPokv6URpgTYp
   hdqulcNhX4SIUNWoSLh5BORvDKBPdFf8YtQ8u3IxeTSIb09+DEtq69k11Or0cAQVsFM3HGW9U9L
   q3+lbwGWYkMSLhp8C5/9gmLDijVQDd1LRKB80a2DQjifEMbPT/s9K+bzYcOiEiBd9KlZY/B0009
   LiJlX8P979vTXw==;
Message-Instance:  m=1;
 h=sha256:
   X2sik1p1R5nRAAQ+X6rtGngLfCZGHcBjPA2YngGNSdg=:
   J3XhpQ/FEcvJEodpkUoBCDcZKCLgHulLRB8Sd7i/yMk=,
  sha512:
   f62RTG5gx8fCqbhJL/HQ7Ae2mQaA13DgUK73/HMM51Q1hBhsX9c80srbkvLCuPSbMVpXo3JOFJJaAOXlBeYy0g==:
   2plEC9sQ9Iyksbtu2vzrD1j2ooFplWwhpCJueezr1VDKYVDOfFqOAJ6SzGN/3YAUc4sXfJR12U9ee6UGsHJw8A==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
	s=s31663417; t=1796135824; x=1796740624; i=w_armin@gmx.de;
	bh=24kDSCsOkal2hX+ZqQiiTisvC57DmQoIXH5NSiHVZvc=;
	h=X-UI-Sender-Class:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:
	 References:MIME-Version:Content-Type:Content-Transfer-Encoding:cc:
	 content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=E1qXRMu8GT8jz73yQTyT8VJJwyLTpDWxJFVMZ7R7vm29kPcxg4zHjhfLII3jpDoo
	 wSAA5zCzMqREWLj70HFXUWU0uX9DEndYLa/agJJLvk/BWNLQWIk3CKAqoZm8bHdVl
	 U9guXLGJrJ2/iIHuB976lDsNfaQIs5zlKegrYTOaQ/57U8pPcBlJ6isvCMMqJMKEO
	 BNmT/+5vMXayr3fB2FhXvLjOO1k9JzoCLusrTyz2Len0LE1fFWMz4/cj9hcp+CAPc
	 tuwUXLLY06bAM7ojFRFXLvE8AU0GAWwwLTvOvWs8xoh3ix/vlgomxWjkdU5htR+Ir
	 k8qpw0sxWsWlVJNzBw==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx104
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1MxlzC-1yPWCE0H2U-00uu6J; Tue, 01
 Dec 2026 15:37:04 +0100
From: Armin Wolf <W_Armin@gmx.de>
To: hansg@kernel.org,
	ilpo.jarvinen@linux.intel.com
Cc: platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	bifangknt@qq.com,
	nicokessler@icloud.com,
	sre@kernel.org,
	linux-pm@vger.kernel.org,
	wse@tuxedocomputers.com
Subject: [PATCH v3 1/9] power: supply: core: Add power_supply_has_property_direct()
Date: Tue,  1 Dec 2026 15:34:37 +0100
Message-ID: <20261201143645.312632-2-W_Armin@gmx.de>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201143645.312632-1-W_Armin@gmx.de>
References: <20261201143645.312632-1-W_Armin@gmx.de>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:zLkeR4WTwMM1nfNeAiXgS7X2V2m4odycLoV3tmDBX3dr+wTBjJx
 XOwwRm9UlGXTocwnjLUFilWvD+/MA6T6HipxxG8+losANjuwh9xBhGorkMpYZkdzefmB5j3
 ledFTe65b0U0iCB6Q3KpHF8Fh70f3f0F7Xxcz+Mgn6vXDCoI0dp7F+3qwUhYrQyrgeyc8Jf
 mLoEJY/+JxipymGYyOGZg==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:ph8+wIL1MbU=;H2wtzHLXdhKAm/vK/a46epcoOmC
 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

Providers of power supply extensions might want to check if a given
power supply supports a given property in order to select a suitable
extension to load.

Add power_supply_has_property_direct() to enable such use cases.

Reviewed-by: Sebastian Reichel <sebastian.reichel@collabora.com>
Reviewed-by: Ilpo J=C3=A4rvinen <ilpo.jarvinen@linux.intel.com>
Signed-off-by: Armin Wolf <W_Armin@gmx.de>
=2D--
 drivers/power/supply/power_supply_core.c | 29 ++++++++++++++++++++----
 include/linux/power_supply.h             |  1 +
 2 files changed, 26 insertions(+), 4 deletions(-)

diff --git a/drivers/power/supply/power_supply_core.c b/drivers/power/supp=
ly/power_supply_core.c
index 1cc203f2780b..847ed7163e70 100644
=2D-- a/drivers/power/supply/power_supply_core.c
+++ b/drivers/power/supply/power_supply_core.c
@@ -1367,17 +1367,38 @@ bool power_supply_ext_has_property(const struct po=
wer_supply_ext *psy_ext,
 	return false;
 }
=20
-bool power_supply_has_property(struct power_supply *psy,
-			       enum power_supply_property psp)
+/**
+ * power_supply_has_property_direct - Check if a power supply property ex=
ists
+ *				      without checking for extensions
+ * @psy: The power supply
+ * @psp: The power supply property to check
+ *
+ * Check if a given power supply supports a given power supply property w=
ithout
+ * taking into account any power supply extensions registered on said pow=
er supply.
+ * This is mostly useful for determining if a power supply extension shou=
ld be
+ * registered for the power supply or not.
+ *
+ * Return: True if the given property exists or false if not.
+ */
+bool power_supply_has_property_direct(struct power_supply *psy, enum powe=
r_supply_property psp)
 {
-	struct power_supply_ext_registration *reg;
-
 	if (psy_desc_has_property(psy->desc, psp))
 		return true;
=20
 	if (power_supply_battery_info_has_prop(psy->battery_info, psp))
 		return true;
=20
+	return false;
+}
+EXPORT_SYMBOL_GPL(power_supply_has_property_direct);
+
+bool power_supply_has_property(struct power_supply *psy, enum power_suppl=
y_property psp)
+{
+	struct power_supply_ext_registration *reg;
+
+	if (power_supply_has_property_direct(psy, psp))
+		return true;
+
 	power_supply_for_each_extension(reg, psy) {
 		if (power_supply_ext_has_property(reg->ext, psp))
 			return true;
diff --git a/include/linux/power_supply.h b/include/linux/power_supply.h
index cce61137aef4..73bcb127d0fc 100644
=2D-- a/include/linux/power_supply.h
+++ b/include/linux/power_supply.h
@@ -934,6 +934,7 @@ extern int power_supply_is_system_supplied(void);
 static inline int power_supply_is_system_supplied(void) { return -ENOSYS;=
 }
 #endif
=20
+bool power_supply_has_property_direct(struct power_supply *psy, enum powe=
r_supply_property psp);
 extern int power_supply_get_property(struct power_supply *psy,
 			    enum power_supply_property psp,
 			    union power_supply_propval *val);
=2D-=20
2.56.1

