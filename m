Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797363885;
	b=hJ9ex4WNIMkqHYpLACIG+Meq1p/74te8p5QRi79jopmy9Ta7Z/d5R7z+XI9vWsyleyZh
	 AGq9KCCpDBTFvvNrP7Szf5jHS6BBImhBHPUgJw0kVc322X6HwlpWVudqIee8UaP1ShdGG
	 5VKqBmQTROAOL0vEXRa6u98w+XPjldTWfwznZeQpUDdiQbruj8UmO2ZRxmJGJ8UyZhVPT
	 LCnNUyLvHaXwdHB1wv2pwFyTJeIIWmb+nYhcZ+sqet3QelhlnCm2q3qglUGlBEiQioms5
	 GZHL6gf1W3gPEyXIdCp3QdLodRsqQQQV5NRDwgg6tUf4wKPfGAVG1jsl/DGmACkfdcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797363885;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 Organization:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type;
	bh=OiStcngxmR/qZO1HUTLe065xX8tmpoVVX3PFPSmg/IU=;
	b=SUtAGbi1c4tJ5LrfunG6JTwuhaABDj7nJgShy7+6iWYk7A2tvudF5PKza6VD1elFtCfd
	 I1z+rlo8hx007+XNyLaZTt75YibOh1lb7654ioJPE4IIfUqRopvtZ62Wev7w5CaqjW2x9
	 +jHIxK4cxmjVluDahY+1/bWYOF1Eu1ihdjdKLfNQFT/rerFJv8AX35ruo56j2zda5ipDn
	 fbybVcmjhMQcmfha4/b8k6Mk10AzE4Z/9qyKjym4CdVfDproeujECL45XlTqbiMUXSuw7
	 xPbaItqJkKB0nCrAfEapVAhSVYihBiecaqLNIC8HRF6nex5XMpqyaszR5EOjLpxR/dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yb9ck6FK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E10D606A31D;
	Tue, 15 Dec 2026 19:44:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yb9ck6FK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 26B221F01564;
	Tue, 15 Dec 2026 19:44:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797363884;
	bh=OiStcngxmR/qZO1HUTLe065xX8tmpoVVX3PFPSmg/IU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Yb9ck6FKEU4dr0QzeR4G4YI/bl7rkiqjk69jWCP+RyO+Y40PQzilU1oGZGgR08Q5O
	 GLhu2DN6bKcpjXdBWRtsegFN97TdP/Z/emkDjtPKf4Qmu0q+eoxkMdxgQtzFJAXp/1
	 DCVKR02KDDHOBYgluJgEM9PNp5wgc4slN+5JZVe16W18uI/F8IdzlevNgdwNsKlsAj
	 dq9m4ju67S/WZ8mY+Zhl628rPR2fvBelEg+J3W8IZeYjjbs/2jGd7mPNtk2FXaeh/m
	 e6h7PMbyq/+yygVtUBZAuGkEBtFT4Fa/5zAkh1pyQ9H5CFvNOOnuMe7FKocQ1bCI5h
	 3QoFIrb1VDz1g==
From: "Rafael J. Wysocki" <rafael@kernel.org>
To: Linux ACPI <linux-acpi@vger.kernel.org>
Cc: Linux PM <linux-pm@vger.kernel.org>,
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
 Elijah Mock <elijah@elijahmock.com>
Subject:
 [PATCH v1 05/14] ACPI: PM: Check target type for power resource references
Date: Tue, 15 Dec 2026 20:33:33 +0100
Message-ID: <2063779.PYKUYFuaPT@rafael.j.wysocki>
Organization: Linux Kernel Development - Intel
In-Reply-To: <5127992.GXAFRqVoOG@rafael.j.wysocki>
References: <5127992.GXAFRqVoOG@rafael.j.wysocki>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 7Bit
Content-Type: text/plain; charset="utf-8"

From: "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>

If the package passed to acpi_extract_power_resources() contains a
reference to an object that does not represent a power resource,
pasing the handle of that object to acpi_add_power_resource() may
cause out-of-bounds accesses to occur down the road.

Add an actual_type check for each element of that package to prevent
the above from occurring.

Fixes: ef85bdbec444 ("ACPI / scan: Consolidate extraction of power resources lists")
Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
---
 drivers/acpi/power.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/acpi/power.c b/drivers/acpi/power.c
index c70e415dafed..bf839c7f981b 100644
--- a/drivers/acpi/power.c
+++ b/drivers/acpi/power.c
@@ -158,7 +158,8 @@ int acpi_extract_power_resources(union acpi_object *package, unsigned int start,
 		struct acpi_device *rdev;
 		acpi_handle rhandle;
 
-		if (element->type != ACPI_TYPE_LOCAL_REFERENCE) {
+		if (element->type != ACPI_TYPE_LOCAL_REFERENCE ||
+		    element->reference.actual_type != ACPI_TYPE_POWER) {
 			err = -ENODATA;
 			break;
 		}
-- 
2.51.3




