Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903979;
	b=kKv53ddAL+PLtQMEfm53lrxHswTzFQ2bYIehMqyKTAHZq1Ag911/Xe4lT8GTh7rbEr8I
	 1Hf070SO9WGBClEehsrryiqUzGOe8bjF3D5JVACZ20TowH0A42u4bsE6EZOxOHwrpEsSk
	 03G5tFgi78FJBjr3dnnmwO1qFSggjemMDaupkmpgOhggNOtPyn830NMafLMpSGcccRQIk
	 ZmIoOIProl9C/HdysCfir2CbJVowR6F1Vw4qFQxUiehqOyRG0+GyqFBAzPaGG675lk82A
	 SLQqkGjGKJbmAl6j+2svw/sHEogY7L/Ee4Av44ISPRQdzKQHYTOFuZxtI8zMGrDRB6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903979;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=WxEFaayBwLexl6nkrTwRX4tpB12shDG1OhERbRz/aIs=;
	b=KAaW4OhXmwnYHZgOFj+bDQ3CxvS4gZDL8iYvoxp2is/eT4O/GAFsCGQULElGJadCvAiR
	 Dx7v5oBT7FEV3x1dzeRQrwzlQFQenYUhEq9sDPNTVPGnAO5WMUBbctANicWFV7V6q0LBN
	 VNW7KhaGNndxF72DWbqb6SCjxn3EPq8cjebYmTpXe83fxLf5B8AH7uM9Sft4jgb8OY3KL
	 UEZBx2pyx8Ax7WbO/daYdLo3f4e/DD1YziXPEfT4tD4Y6bOSv9X76L3NWjrnOPuNgwnML
	 HA6F3RNP0FSGDEPUgw1lCuyWEMBpEGWcdx9/Er9tFla1Kxo/G3GpUGW8SWlHOtMfx7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=KXHJLFPw;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=GwcBgMCF;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5475606A334
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 11:59:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5475606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=KXHJLFPw;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=GwcBgMCF
Date: Thu, 10 Dec 2026 11:59:35 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796903977;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=WxEFaayBwLexl6nkrTwRX4tpB12shDG1OhERbRz/aIs=;
	b=KXHJLFPwAmeYCBmoxsDd97mbuMyFtc/LmQULMrz+q2FQnOYaxwy5qnt65n+xr/nLniRg4s
	OaO5sd4easUWU4J9L1U96slHnGdhGVj0DYs3L+joMGzcDeYYQS3NsXdwRfFIlfWngp14KP
	VTXkCcuBwPOAkKqZrN4sy5pyBjpnAntXORTrBT3tI562qJwEQQhtFaOmwDN+G2N2x2jAJi
	0rpERnd1/4cYdlUFGcH3qXtL4ZpjW/7LsAB+tn6Nlxi6zbDhIC4sIWluykia4PRqGJS3IL
	YqkTu9CifMsGSngP+e8EylY1EROsTX7RytFzMsY+JbdawC+CLa1Jov+C04EIRA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796903977;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=WxEFaayBwLexl6nkrTwRX4tpB12shDG1OhERbRz/aIs=;
	b=GwcBgMCFMRQiC2QnKWpMz1b0SEWaNEzgBdJBXDjso/ks7ggDTUsWQK3vyTW0RgHVjwsvIB
	PEbnawekcEBdNtDw==
From: "thermal-bot for Maciej Wieczor-Retman" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-pm@vger.kernel.org
To: linux-pm@vger.kernel.org
Subject: [thermal: thermal/linux-next] ACPICA: events: Handle GPEs' Notify
 dispatch type
Cc: "Maciej Wieczor-Retman" <maciej.wieczor-retman@intel.com>,
 "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>, daniel.lezcano@kernel.org
In-Reply-To: =?utf-8?q?=3C89657fbf116a900dccae0594c675fb0259032d8f=2E1795194?=
 =?utf-8?q?329=2Egit=2Emaciej=2Ewieczor-retman=40intel=2Ecom=3E?=
References: =?utf-8?q?=3C89657fbf116a900dccae0594c675fb0259032d8f=2E17951943?=
 =?utf-8?q?29=2Egit=2Emaciej=2Ewieczor-retman=40intel=2Ecom=3E?=
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179690397557.2286038.10714213467511802370.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the thermal/linux-next branch of th=
ermal:

Commit-ID:     e4fa1f597e430ac37a6d31210cdcd1677f3a6ca3
Gitweb:        https://git.kernel.org/pub/scm/linux/kernel/git/thermal/linux.=
git//e4fa1f597e430ac37a6d31210cdcd1677f3a6ca3
Author:        Maciej Wieczor-Retman <maciej.wieczor-retman@intel.com>
AuthorDate:    Fri, 20 Nov 2026 18:18:56 +01:00
Committer:     Rafael J. Wysocki <rafael.j.wysocki@intel.com>
CommitterDate: Thu, 26 Nov 2026 14:41:36 +01:00

ACPICA: events: Handle GPEs' Notify dispatch type

The NotifyList is a list of devices that are tied to a single GPE. All
devices on the list shall be notified if the GPE fires. Devices can have
different parent tables - for example a DSDT can own some devices while
a separate SSDT can own a couple of different ones.

GPE dispatch can be of the Notify type. When it is, the cleanup consists
of removing devices from the GPE's device NotifyList - but only the ones
that match the ID of the table that is getting unloaded. One also has to
check the option of the NotifyList being stored away in the handler
MethodNode pointer, similar to how the Method type is treated.

Freeing the GPE notify info entries tied to device nodes taken off the
NotifyList should happen after the spinlock is released as some
platforms can't handle freeing/allocating when holding spinlocks.

Link: https://github.com/acpica/acpica/commit/c0a1faa4e478
Signed-off-by: Maciej Wieczor-Retman <maciej.wieczor-retman@intel.com>
Link: https://patch.msgid.link/89657fbf116a900dccae0594c675fb0259032d8f.17951=
94329.git.maciej.wieczor-retman@intel.com
Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
---
 drivers/acpi/acpica/evgpe.c | 146 +++++++++++++++++++++++++++++++++++-
 1 file changed, 146 insertions(+)

diff --git a/drivers/acpi/acpica/evgpe.c b/drivers/acpi/acpica/evgpe.c
index f2d603f..3750203 100644
--- a/drivers/acpi/acpica/evgpe.c
+++ b/drivers/acpi/acpica/evgpe.c
@@ -537,6 +537,96 @@ error_exit:
=20
 /***************************************************************************=
****
  *
+ * FUNCTION:    acpi_ev_notify_list_has_owner
+ *
+ * PARAMETERS:  notify          - List of notify dispatch events
+ *              owner_id        - Table owner_id being unloaded that should =
match
+ *                                one of the notify device nodes on the list
+ *
+ * RETURN:      Return TRUE if at least one of the device nodes matches the
+ *              passed owner_id. Return FALSE if all notify list objects don=
't
+ *              match the passed owner_id.
+ *
+ * DESCRIPTION: Check whether at least on object on the notify list matches =
its
+ *              owner_id to the one passed as a function parameter. That mea=
ns
+ *              that at least one device has ownership over an object on this
+ *              notify list.
+ *
+ ***************************************************************************=
***/
+static u8 acpi_ev_notify_list_has_owner(struct acpi_gpe_notify_info *notify,
+					acpi_owner_id owner_id)
+{
+	while (notify) {
+		if (notify->device_node->owner_id =3D=3D owner_id) {
+			return (TRUE);
+		}
+		notify =3D notify->next;
+	}
+	return (FALSE);
+}
+
+/***************************************************************************=
****
+ *
+ * FUNCTION:    acpi_ev_unlink_notify_list_dev_id
+ *
+ * PARAMETERS:  owner_id        - Table owner_id being unloaded that should =
match
+ *                                the devices on the notify_list.
+ *              notify_list     - Address of the notify_list from the GPE
+ *              to_free_list    - Address of a struct acpi_gpe_notify_info p=
ointer that
+ *                                will later be used to free the device obje=
cts
+ *                                from the list that match the owner_id
+ *
+ * RETURN:      Return TRUE if the original notify_list was emptied after the
+ *              unlinking is done. Return FALSE otherwise.
+ *
+ * DESCRIPTION: Helper in processing the notify_list during table unloading.
+ *              notify_list can contain devices from other tables. Only devi=
ces
+ *              from the table currently getting unloaded should be cleared =
from
+ *              this list. This helper parses the list and moves nodes that
+ *              match the unloaded table's ID to a separate single linked li=
st.
+ *              That list shall be later freed node by node. It shouldn't be
+ *              freed immediately as freeing/allocating should be avoided on
+ *              some system when the global spinlock is held.
+ *
+ ***************************************************************************=
***/
+static u8
+acpi_ev_unlink_notify_list_dev_id(acpi_owner_id owner_id,
+				  struct acpi_gpe_notify_info **notify_list,
+				  struct acpi_gpe_notify_info **to_free_list)
+{
+	/* Cursor pointer that will move through all notify_list nodes addresses */
+	struct acpi_gpe_notify_info **notify_pointer =3D notify_list;
+	/* Currently looked at structure in the loop iteration */
+	struct acpi_gpe_notify_info *node =3D *notify_pointer;
+
+	/*
+	 * Go through all Notify structures to find devices matching the owner_id
+	 * that is getting unloaded
+	 */
+	while (node) {
+		if (node->device_node->owner_id =3D=3D owner_id) {
+			/* Modify original list by unlinking Node */
+			*notify_pointer =3D node->next;
+			/* Link the unlinked node to the to-be-freed list */
+			node->next =3D *to_free_list;
+			*to_free_list =3D node;
+		} else {
+			/* Move the cursor one node further */
+			notify_pointer =3D &node->next;
+		}
+		/* Grab the next node or NULL if there is no more */
+		node =3D *notify_pointer;
+	}
+
+	/*
+	 * If the original list was emptied return TRUE so that the caller knows to
+	 * move the dispatch type from Notify to None
+	 */
+	return (*notify_list =3D=3D NULL);
+}
+
+/***************************************************************************=
****
+ *
  * FUNCTION:    acpi_ev_dispatch_type_hidden_handler
  *
  * PARAMETERS:  gpe_event_info  - Struct where GPE dispatch type is stored
@@ -560,6 +650,7 @@ acpi_ev_dispatch_type_hidden_handler(struct acpi_gpe_even=
t_info *gpe_event_info,
 {
 	u8 gpe_dispatch_type =3D ACPI_GPE_DISPATCH_TYPE(gpe_event_info->flags);
 	struct acpi_gpe_handler_info *handler;
+	struct acpi_gpe_notify_info *notify;
=20
 	switch (gpe_dispatch_type) {
 	case ACPI_GPE_DISPATCH_METHOD:
@@ -570,6 +661,13 @@ acpi_ev_dispatch_type_hidden_handler(struct acpi_gpe_eve=
nt_info *gpe_event_info,
 		}
 		break;
=20
+	case ACPI_GPE_DISPATCH_NOTIFY:
+		notify =3D gpe_event_info->dispatch.notify_list;
+		if (!acpi_ev_notify_list_has_owner(notify, owner_id)) {
+			return 0;
+		}
+		break;
+
 	/* Method or Notify can be saved if the handler is present */
 	case ACPI_GPE_DISPATCH_HANDLER:
 	case ACPI_GPE_DISPATCH_RAW_HANDLER:
@@ -584,6 +682,14 @@ acpi_ev_dispatch_type_hidden_handler(struct acpi_gpe_eve=
nt_info *gpe_event_info,
 				return 0;
 			}
 			break;
+		case ACPI_GPE_DISPATCH_NOTIFY:
+			if (!acpi_ev_notify_list_has_owner(
+				    ACPI_CAST_PTR(struct acpi_gpe_notify_info,
+						  handler->method_node),
+				    owner_id)) {
+				return 0;
+			}
+			break;
 		default:
 			return 0;
 		}
@@ -620,6 +726,8 @@ acpi_status acpi_ev_clear_gpe_dispatch_by_owner(acpi_owne=
r_id owner_id)
 	acpi_status status =3D AE_OK;
 	u32 gpe_dispatch_type;
 	struct acpi_gpe_handler_info *handler;
+	struct acpi_gpe_notify_info *list;
+	struct acpi_gpe_notify_info *free_list =3D NULL;
=20
 	ACPI_FUNCTION_TRACE_U32(ev_clear_gpe_dispatch_by_owner, owner_id);
=20
@@ -708,6 +816,20 @@ acpi_status acpi_ev_clear_gpe_dispatch_by_owner(acpi_own=
er_id owner_id)
 						ACPI_GPE_DISABLE);
 					break;
=20
+				case ACPI_GPE_DISPATCH_NOTIFY:
+					if (acpi_ev_unlink_notify_list_dev_id(
+						    owner_id,
+						    &gpe_event_info->dispatch
+							     .notify_list,
+						    &free_list)) {
+						gpe_event_info->flags &=3D
+							~ACPI_GPE_DISPATCH_MASK;
+						(void)acpi_hw_low_set_gpe(
+							gpe_event_info,
+							ACPI_GPE_DISABLE);
+					}
+					break;
+
 				case ACPI_GPE_DISPATCH_HANDLER:
 				case ACPI_GPE_DISPATCH_RAW_HANDLER:
=20
@@ -725,6 +847,22 @@ acpi_status acpi_ev_clear_gpe_dispatch_by_owner(acpi_own=
er_id owner_id)
 							~ACPI_GPE_DISPATCH_MASK; /* -> NONE */
 						handler->originally_enabled =3D
 							FALSE;
+					} else if (gpe_dispatch_type =3D=3D
+						   ACPI_GPE_DISPATCH_NOTIFY) {
+						list =3D ACPI_CAST_PTR(
+							struct acpi_gpe_notify_info,
+							handler->method_node);
+						if (acpi_ev_unlink_notify_list_dev_id(
+							    owner_id, &list,
+							    &free_list)) {
+							handler->original_flags &=3D
+								~ACPI_GPE_DISPATCH_MASK;
+							handler->originally_enabled =3D
+								FALSE;
+						}
+						handler->method_node =3D ACPI_CAST_PTR(
+							struct acpi_namespace_node,
+							list);
 					}
 					break;
=20
@@ -740,6 +878,14 @@ acpi_status acpi_ev_clear_gpe_dispatch_by_owner(acpi_own=
er_id owner_id)
 	}
=20
 	acpi_os_release_lock(acpi_gbl_gpe_lock, flags);
+
+	/* Free the free_list elements from the Notify path */
+	while (free_list) {
+		list =3D free_list->next;
+		ACPI_FREE(free_list);
+		free_list =3D list;
+	}
+
 	(void)acpi_ut_release_mutex(ACPI_MTX_EVENTS);
 	return_ACPI_STATUS(status);
 }
