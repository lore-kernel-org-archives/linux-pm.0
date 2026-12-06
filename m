Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796573910;
	b=FpK5Ss7HTamxQMlL91bivprYN+NbQ1tZO4htul2YLAG8LNZEwF8Phs4g+2xnELaQTIvL
	 ziuVg6rHdWswnrfK6ODV67koqFgsfSM09Wz0m/DXFBCPz5NomRN4+Dd1Rc5inrJSVT0mc
	 9eUaDsjuIZBT71BI6iQuBD89ke0TK9jn5xhLfekHHnqQe/mWKF3mbZIwGWgPxO+tHBgSM
	 59NuVc8OBDtGqKbI/LakwkjTy4AufDPjE6JgdUOI5mheBS0+zLB0rznweEU+G9xp0UBWa
	 F2jeWs/jo4uFaCCzM8YoeKlMSvJBud8ZPo4OAGw2FpTDiUOEzys+hr+p8C9p/MqjyBA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796573910;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=167OY019TCsOYPVKm5qajN5ivhxIUkY4aX+zJQ8EO8k=;
	b=5tbHg7U250pE89iyVofke2S6dUxnTZuDqWtt+Xhk4ePK7bA0EeMx2YtI1ofdRAD3Yt7U
	 5kq5PIB0h9nX+lmq2YnvIJY3P21s2+e2QQnV1WaJ4NVHqjKETqWsdkWOiVqzY7MYNjYga
	 SEJEJ3ES0aHhX/uEVQkGuGINZ/bZo5sn4uQp+9ZlK33flnEsBLtKy3a4iilfBgcfonIX4
	 aJruJuT5PGYOQbIrEeRt7xnTJrPmjEI4NSk+koiwVQhsQuVKNd9dR/TQks28wJ34716ba
	 Vw2sg8wHY1/chy1WneyOEJRkxhwpizHPGXPwXflhwPfMlqO3bnktLVzj5ffZfPugIBg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TahMFigz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96109606A681;
	Sun,  6 Dec 2026 16:18:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TahMFigz
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796573910;
	b=ZofFEzrQMIoC49FXam+fhLxRwKbTKqT46SpZlARm2Ce4irJRINTd6eEigNP4LVspy55E
	 MMVrOWaoc9BwUgEPwBUTcilWXKr5OcT7WYyCadZmT6BNv7EYe9XLsaqNFkAACqghjRI19
	 /reEZg9zltfIQSK58h8IywUbwIfgGd2E2z1AAY7+/vcR8Q3X7KMyQHRh9Tf0vwwIAxUPl
	 7vUA85M4TBocG5N/PW5G522x9yZG6L8P1jwe8IDFi+Mfmsduuk+mtT6340NA4twJC9OlT
	 B+mNhpwUDQUpdjTA207+Fm+eqDenfTEvLqeoNgj/x8qxmkltywnvNlyy/LLRKep2yeg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796573910;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=167OY019TCsOYPVKm5qajN5ivhxIUkY4aX+zJQ8EO8k=;
	b=jLL2DQFIrLHVnwnYxSfLaSL28VJgZUh+dOhvY4FPCtUiXs/tsCnECNM3TUOpTO2xYgCI
	 pwGxCEte3vBF0/zwRkWpN3Tr76mKo8wISAYUZ0e8SBhEVYgXK+phdHNa+ZMWAwBR/SAeJ
	 r+yQoZLllJ9XpKXOY4WwDdmhbldpyLEbyowOeiv1vJtZsTD0kiUNliI2H4WblrZX0Ylqh
	 Yp5Iu/rDeli+cnDX1ZrQ+RaQ8zbepoFYQtQNrtbYVj+WBGaB+xxRJMjlxzrKmiY+pXPIC
	 +KuU0G1W5xn+4IdkP7aayDDYXpp3go98TSlIsfxpwY+2zoMR1EKCG3YqOBA4VmBuyyQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id BFA371F00A13;
	Sun,  6 Dec 2026 16:18:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796573910;
	bh=167OY019TCsOYPVKm5qajN5ivhxIUkY4aX+zJQ8EO8k=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=TahMFigz7bAieTbLYsoO7bLECvSjnleSU0M6J2mZ/Z/HTCigaF7Oi9OF6Qg+uQERu
	 l2SsZsdJmDJkbU5//ZJuVu6wMAyc2jFuRJEaSoknwWiknAUfbSe2Mbx5DW4dpBq6bX
	 x9zijLYIhHPjjhHxIvYruaTeL7imJlUB2TPIWQVCWKYkcGJ2kX7d9P/93r6dcRV9lv
	 JgtKvag4mk5p+VE4b/DK5oBt4E5ZMhDs1LtjjD8GDoOsdZKjkcctcheIpoJscG8hw2
	 bPHVStYjhEHq6F2snW7VrTTvITQ1DmpVL6p98Y4ry1ATKl6jDBT/DY9WaYnZ6Lx1SG
	 gdci1pKmF+kGA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4EBA6507EE;
	Sun,  6 Dec 2026 16:18:29 +0000 (UTC)
From: Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>
Date: Sun, 06 Dec 2026 16:16:46 +0000
Subject: [PATCH 6.12.y] power: supply: Use
 power_supply_external_power_changed() in __power_supply_changed_work()
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261206-psy-guard-612b-v1-1-81b8efd7bc14@certik.com>
X-B4-Tracking: v=1; b=H4sIAG2KFWsC/1WNTQ6CMBBGr0Jm7SCtSUWvQly00xFqTCEdMBLC3
 W115fK9fD8bCKfAAtdqg8SvIGGMGdShAhps7BmDzwy60UbpxuAkK/aLTR4zO9SOqG1PZ2suBLk
 0Jb6H93ewA1MrXa9w+3lZ3INpLmsl6awwumQjDUUJRz+P4xOLP/6/wL5/AJsH7k+pAAAA
X-Change-ID: 20261206-psy-guard-612b-2bcc8837a69c
To: stable@vger.kernel.org
Cc: hdegoede@redhat.com, sebastian.reichel@collabora.com, sre@kernel.org, 
 linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796573805; l=3224;
 i=dickson.wu@certik.com; s=dickson-b4; h=from:subject:message-id;
 bh=BWoJdpFBm3Jn217IONsIx8mUkSmWIBKbWslmOli6CZk=;
 b=TtVHOnQA3u1j6Ao2mTVuRvkrrq24L9UCZg9QwRP3GA2Mv0dnY+kgEfCqO1HHF3uZZxo8itfRm
 kvTIqyAluRNAxIMWNERN60E1GMLWGug+xAxt7y/MbNeGpqzmsQna1P3
X-Developer-Key: i=dickson.wu@certik.com; a=ed25519;
 pk=fxH7FS4FdojeJSGLJzgKdfO51Rvr4EW30yinj2mc1vg=
X-Endpoint-Received: by B4 Relay for dickson.wu@certik.com/dickson-b4 with
 auth_id=1647
X-Original-From: Dickson Wu <dickson.wu@certik.com>
Reply-To: dickson.wu@certik.com

From: Hans de Goede <hdegoede@redhat.com>

commit 04d9741493e7a1d17d2109f4c9ea21f3314666b4 upstream.

The power-supply core is designed so that power-supply driver callbacks
such as get_property() and external_power_changed() will not be called
until the power-supply's parent driver's probe() function has completed.

There is a race where power_supply_changed() can be called for a supplier
of a power-supply which is being probed after the device_add() in
__power_supply_register() but before the parent driver's probe() function
has completed. Hitting this race breaks the power-supply core's design
to not call power-supply driver callbacks before probe() completion.

This problem is caused by __power_supply_changed_work() calling
the external_power_changed() directly rather then going through
the power_supply_external_power_changed() helper which correcly checks
psy->use_cnt .

Switch to using power_supply_external_power_changed() to fix this race.

Signed-off-by: Hans de Goede <hdegoede@redhat.com>
Link: https://lore.kernel.org/r/20241215172133.178460-2-hdegoede@redhat.com
Signed-off-by: Sebastian Reichel <sebastian.reichel@collabora.com>
Signed-off-by: Dickson Wu <dickson.wu@certik.com>
---
This is a prerequisite for the CVE-2026-99444 fix 5c1c602463d5
("power: supply: sbs-battery: disable polling before supply teardown"),
whose 6.6.y backport needs it. 6.12.y already has the SBS poll-work
fix (3146e3774517), but its core still calls external_power_changed()
directly from __power_supply_changed_work(), so a supplier event can
reach a supply that is still probing (use_cnt still 0) and queue SBS
polling. 6.18.y and 7.3.y have this commit; 6.12.y does not. Clean
cherry-pick.

Tested on v6.12.120 (no power_supply changes in v6.12.121):
- x86_64 W=1 build of drivers/power/supply/power_supply_core.o, base
  vs patched, no new warnings
- booted base and patched kernels under QEMU/KVM: an sbs-battery on an
  i2c-stub bound, reported status and unbound cleanly, and the
  power_supply kselftest on test_power gave 17 passes, 16 optional
  property skips and no failures on both. The probe-time race itself
  was not reproduced.

The backport and the test runs were prepared with AI coding tools
(OpenAI Codex agents, with review by Claude). I went over the result
before signing off.
---
 drivers/power/supply/power_supply_core.c | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/drivers/power/supply/power_supply_core.c b/drivers/power/supply/power_supply_core.c
index 9610ea1c341d..0e113f40ff96 100644
--- a/drivers/power/supply/power_supply_core.c
+++ b/drivers/power/supply/power_supply_core.c
@@ -70,10 +70,8 @@ static int __power_supply_changed_work(struct power_supply *pst, void *data)
 {
 	struct power_supply *psy = data;
 
-	if (__power_supply_is_supplied_by(psy, pst)) {
-		if (pst->desc->external_power_changed)
-			pst->desc->external_power_changed(pst);
-	}
+	if (__power_supply_is_supplied_by(psy, pst))
+		power_supply_external_power_changed(pst);
 
 	return 0;
 }

---
base-commit: 9d1a0a88d90ae4f45ec1a123b0a20ffd35ae54e4
change-id: 20261206-psy-guard-612b-2bcc8837a69c

Best regards,
--  
Dickson Wu <dickson.wu@certik.com>


