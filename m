Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797637743;
	b=EMi9f9cz2rE58rMdQ4HhXt1lc56J9R37bblvEdLR+zpQ6CG3qgzIpGxi8veqWmSn6qvk
	 3r6/9acuXzb7wogyiUcwRCCncgCH9GtKnuG7FSz/RGUR7d8naT/xi/zDEl5FCOcK6pqUm
	 AInUNT4dSTmmwMfOnUuOevZ+KwKWgNUkknIAecuCRzq6cZ7p9qTry0KXyVTORotR7mrpa
	 DpuzBRxC4DAijYuAQG6V8eBuy80kXQEtCzcylT8JXiconS2/0Lrv3gByY1uTlaSlGiVXz
	 yx+EvvGRDBclti4BXm1pJOMxPyUqLM0rOcm2mdCWH4/gw71FkimUdedAS2hlP2I0Wxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797637743;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=3xLdtrYovEoCTdomE8muaVe8L0VckMsJI/7NgRnREfE=;
	b=AdWiYakmiIuZrmjZuxY6rsdxRF69XMpu4ogbhI/76WUQbE6uQVO6TGv5t7b2Xuk9gGM1
	 WR5VuxeGQHZ72ZA27r0PY/B/jYzdhViEPBuYgZryDhunVQGs4BM41XdKLlDwwKMJBkGeZ
	 ofp/8BLQQLO/Fudme18qs4cAoIgsAJzCUxC+aL0Qw1+5ZVfmxNcSXibihP976ALCdxRP/
	 1+gNeIYHNK1bHUSlWQ7alGnKYxLIlzXGrWjg+p1V+JJXwMxs9VTjhMIGYzUh1fz4jFPxg
	 uDmd/1h6eg2RZlHXe1DO8V059/IDCLS9pqbopiMGBF4B/LSE6jDmzdcWTr+AGkGm21g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m2BVBQLE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 220B2606A32E
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 23:49:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m2BVBQLE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CCA751F000DB
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 23:49:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797637743;
	bh=3xLdtrYovEoCTdomE8muaVe8L0VckMsJI/7NgRnREfE=;
	h=From:Date:Subject:To:Cc;
	b=m2BVBQLEZXZbA410c7ZJd23BoLSLiFIm2ug1Lk9u7MiNuPBw7YGHEic8KtGHqSQ7D
	 m4ZCwFiIKVk+/YffJQrcd2LHkn7SIQJtnD/8zfwUqWAoO35QA22iAHCNAKNNNouTVO
	 9IBYtolBu/tQLooIf0VefbbZGWlC2FmAW7u3eLNVoWYOKyTGJn21xWbujULJC6peuM
	 XvBLS82vke2VS6BjpN+7+HR7OciaWByUeVXlmyfFMQ6skrSxztg4NpG5viwRn64h7M
	 ATtlvCgUc9SH/oGSjq407XNneu755VFgTyvqjoGlrWFjrgXemoFYXnqTM8p+/CkzjI
	 4xVjEA6y/mCPQ==
Received: by mail-lf1-f42.google.com with SMTP id 2adb3069b0e04-5c39fd557d5so1748957e87.0
        for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 15:49:02 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHcXPaNUUDGH1aux50aMSFUNZTbOvgcDjLmQOFstbUFk24dTD5ZbaWkKJshbf46lSv9/s/Uc1pbug==@vger.kernel.org
X-Gm-Message-State: AB4q+uF/Bmw3pEgQMjbRLMQm77qD9JVmxF5zpJusgc9aeHTFouAPEmE4
	J1wkMJ9FppCbkUC4thU4LsmzFGV6DjPiKO08aIhvjFsLl7EPf2l7ZtlS9xxRYRy9AuLDyNh+e4q
	+RlqjK4Gm6ej2nQ/xXXGQOagFKkKG/B0=
X-Received: by 2002:a05:6512:3f1f:b0:5c3:239d:5743 with SMTP id
 2adb3069b0e04-5c56cd6fb53mr996371e87.17.1797637741223; Fri, 18 Dec 2026
 15:49:01 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>
Date: Sat, 19 Dec 2026 00:48:48 +0100
X-Gmail-Original-Message-ID: <CAJZ5v0iUEMcMJ+Fkzdejr5r=hVTCJ4BVz9r5=01+rDt70=XrzA@mail.gmail.com>
X-Gm-Features: Aa3M54rkhznlXR_ZXiq2aHLDOp0lDEHLsGzUcf58A9KmAH_AULRDvOKkx-RHmgY
Message-ID: <CAJZ5v0iUEMcMJ+Fkzdejr5r=hVTCJ4BVz9r5=01+rDt70=XrzA@mail.gmail.com>
Subject: [GIT PULL] ACPI support updates for 7.5-rc1
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: ACPI Devel Maling List <linux-acpi@vger.kernel.org>, Linux PM <linux-pm@vger.kernel.org>, 
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Linus,

This is sent early because I will be mostly offline for the next two
weeks.

Please pull from the tag

 git://git.kernel.org/pub/scm/linux/kernel/git/rafael/linux-pm.git \
 acpi-7.5-rc1

with top-most commit 2e13bf5f7450a05370abd83c2518b83e6ff698b2

 Merge branch 'acpi-driver'

on top of commit 292ac9b693fa0ccb541abb54c60a8507507ce364

 Linux 7.4-rc6

to receive ACPI support updates for 7.5-rc1.

The most significant part of this material is the ACPICA code update
covering the 20260930 upstream release and multiple fixes on top of it.
The most interesting changes in the 20260930 release are also fixes,
although it includes a few new definitions and a debug output
improvement.

In addition to the above there are fixes and cleanup of the core ACPI
device enumeration code, sysfs interface, ACPI device properties
handling, ACPI power management, ACPI PCI root handling, and FPDT
table parsing.

There are also new IRQ override quirks, new EC GPE selection quirks,
and multiple updates of the generic ACPI device drivers mostly
consisting of fixes and assorted cleanups.  One of those updates
that is not exactly a fix causes the ACPI Time and Alarm Device (TAD)
driver to be preferred to the EFI RTC driver so long as the TAD in the
ACPI tables supports the RTC interface.

Moreover, a new document is added to describe the Silicon Labs CP2112
enumeration, and there are ACPI tools build updates and an update of
the ec_access utility.

Specifics:

 - Fix typo in the IOVT_IOMMU table definitions in ACPICA (Maciej
   Wieczor-Retman)

 - Prevent saving discarded objects by mistake when updating object
   references in ACPICA (Maciej Wieczor-Retman)

 - Check ANOBJ_IS_ALIAS in ACPICA only if the code is run by the
   compiler to prevent memory leaks in acpiexec (Maciej Wieczor-Retman)

 - Fix copying PCC source buffer data and zero size non-NULL PCC buffer
   handling in ACPICA (Maciej Wieczor-Retman)

 - Fix wrong table unload and notify call order and global table read
   synchronization in ACPICA (Maciej Wieczor-Retman)

 - Address multiple issues in the events handling code in ACPICA (Maciej
   Wieczor-Retman)

 - Add Root Complex PASID Flags field to the IORT table definition in
   ACPICA (Vidya Sagar)

 - Fix parse tree memory leak on AML execution error unwind in ACPICA
   (Iurii Trukhin)

 - Fix table buffer leak when Load fails verification in ACPICA (Pawel
   Chmielewski)

 - Resolve package index references in Local or Arg stored objects used
   as integer operands in ACPICA (Leonard Lausen)

 - Adapt the MPAM definition in ACPICA to MPAM ACPI spec v3.1 (Andre
   Przywara)

 - Update ACPICA version to 20260930 (Maciej Wieczor-Retman)

 - Fix truncated count of external control methods in iASL (Maciej
   Wieczor-Retman)

 - Complete adding KEYP support to iASL (Pawel Chmielewski)

 - Add support for the MISC table, introduced in ACPI 6.5, to ACPICA
   (Pawel Chmielewski)

 - Add ACPI_MSG_DEBUG to set KERN_DEBUG for debug output in ACPICA
   (Mario Limonciello)

 - Add UBRT (UnifiedBus Root Table) definitions to ACPICA (Hanjun Guo)

 - Fix possible underflow and NULL pointer dereference in namestring
   processing in ACPICA (Maciej Wieczor-Retman)

 - Add _Ixx GPE object support to ACPICA (Maciej Wieczor-Retman)

 - Fix a possible NULL pointer dereference when trying to store an
   empty buffer into an indexed string or buffer in ACPICA (Maciej
   Wieczor-Retman).

 - Fix an unused-but-set-variable build warning in ACPICA (purofle)

 - Fix multiple issues related to input validation, bounds checking,
   cleanup after table unload, error handling and the handling of node
   types and object references in ACPICA (ikaros, Rong Zhang)

 - Clear GPE dispatch by owner during table unload in ACPICA (ikaros)

 - Fix layout of CEDT RDPAS in ACPICA (Dave Jiang)

 - Remove redundant subtraction from table checksum verification in
   ACPICA (Maciej Strozek)

 - Introduce a new HEST notification type for RISC-V SSE events into
   ACPICA (Himanshu Chauhan)

 - Fix typos in ACPICA comments (Colin Ian King)

 - Skip acpi_scan_dep_init() during ACPI processor object
   registration (Hans de Goede)

 - Simplify ACPI companion lookup for specific device types (Rafael
   Wysocki)

 - Expose BDAT data region via sysfs and address multiple issues in the
   ACPI sysfs interface (Jamie Nguyen)

 - Fix acpi_object_path() return value and simplify ACPI object path
   handling with the help of __free() (Rafael Wysocki)

 - Do not free embedded subnode packages when processing ACPI device
   properties, fix leaked buffers after skipped properties, and verify
   nested _DSD packages (Kang Chen, Xu Rao)

 - Add ACPI IRQ override quirks for MECHREVO Jiaolong15 GM5RGEE,
   MECHREVO GM6XG0X, and MECHREVO GM7RG7M (Andrei Galiant, kagaminehaku,
   Xiuqi Xu)

 - Fix ioremap leak in a fpdt_process_subtable() error path (Guanghui
   Feng)

 - Avoid u64 multiplication overflow when processing residency counters
   retrieved from the LPIT ACPI table (Moncef Mechri)

 - Take native PME control when enumerating PCI root on Apple machines
   using _OSI("Darwin") (Francisco Beltr=C3=A1n Millal=C3=A9n)

 - Prevent unsafe module unloading and unsafe manual bind/unbind of the
   ACPI processor driver (Christian Loehle)

 - Add DMI quirk to restrict max_cstate to C1 for the HA0QING A520 board
   to prevent the processor from entering broken deep C-states (Munique
   Feitoza)

 - Check the ACPI _CST register buffer length when processing C-state
   packages (Kang Chen)

 - Adjust the ACPI APEI GHES driver to poll error sources at the poll
   intervals read from HEST without rounding (Ahmed Abdelfattah)

 - Validate length of the Vendor Error Type Extension structure in the
   ACPI APEI EINJ driver (Zenghui Yu)

 - Use the DSDT GPE on all Lenovo Ice Lake (*IIL*) laptops (Gabriel
   Monteiro de Souza)

 - Add EC GPE quirk entries for HP Pavilion Gaming 15-dk0xxx, Lenovo
   82C5, and Lenovo Yoga S740-14IIL (Abhishek Tamboli, Amir Sabbaghi)

 - Reject out-of-range _BQC indexes in the ACPI video bus device driver
   (Kang Chen)

 - Remove an unnecessary acpi_disabled check from the generic ACPI
   button driver (Hans de Goede)

 - Prefer the ACPI TAD driver to the EFI RTC driver if the ACPI TAD
   provides the RTC interface (Hamza Mahfooz)

 - Improve runtime PM handling during driver removal in the ACPI TAD
   driver and remove a redundant pm_runtime_suspend() call from probe
   in it (Rafael Wysocki)

 - Check for a missing _GRT return object in the ACPI TAD driver to
   avoid dereferencing a NULL pointer (David Cemin)

 - Add wake support for wake-capable interrupts in the ACPI GED driver
   to allow them to wake up the system from suspend-to-idle (Rui Qi)

 - Add sleep quirk for ASUS ROG Flow X13 GV301Q to the ACPI AC driver to
   allow AC plug-in notifications to work (Hugo Sales)

 - Make the ACPI battery driver report discharging when state is 0 with
   nonzero rate on battery (Jaroslav Hejtmanek)

 - Handle negated 16-bit discharge rates in the ACPI battery driver (Ana
   Veto)

 - Make the ACPI battery driver refresh the battery asynchronously after
   system resume (Paul Menzel)

 - Add unified battery hook mechanism for the ACPI battery and ACPI SBS
   drivers (Jordan Brough)

 - Serialize battery state refreshes in the ACPI SBS driver to reduce
   pressure on the SMBus interface (Penkacelsus)

 - Add missing MODULE_DESCRIPTION() to the ACPI fan driver (George
   Karagounis)

 - Assorted cleanups of the ACPI fan driver (Rafael Wysocki)

 - Fix issues related to synchronization with user space in the ACPI
   Platform Firmware Update and Telemetry driver (Chad Aldreda)

 - Move the i2c-muxes document to the i2c/ subdirectory and add Silicon
   Labs CP2112 enumeration document to the ACPI documentation (Danny
   Kaehn)

 - Fix potential table item leak on removal in the ACPI configfs
   interface (Guangshuo Li)

 - Validate write values in the ec_access utility before casting them to
   uint8_t (Zhu Jun)

 - Link include/acpi instead of copying it and rebuild objects when a
   header they include changes during ACPI tools builds (Fuad Tabba)

 - Unify acpi_device_id list terminators in multiple generic ACPI
   device drivers (Uwe Kleine-K=C3=B6nig)

 - Improve PNP documentation (Uwe Kleine-K=C3=B6nig)

This material had merge conflicts in linux-next with the drivers-x86
tree:

https://lore.kernel.org/lkml/axLgHiAOH-r9fH39@sirena.org.uk/

with the usb tree:

https://lore.kernel.org/lkml/axbjAoMbHVuGtNJS@sirena.org.uk/

and with the sound tree:

https://lore.kernel.org/lkml/ayKK1ECqBRTQWvIU@sirena.org.uk/

Thanks!


---------------

Abhishek Tamboli (2):
      ACPI: EC: Add quirk for Lenovo 82C5
      ACPI: EC: Add quirk for HP Pavilion Gaming 15-dk0xxx

Ahmed Abdelfattah (1):
      ACPI: APEI: GHES: Poll error sources at their poll interval

Amir Sabbaghi (1):
      ACPI: EC: Add quirk for Lenovo Yoga S740-14IIL

Ana Veto (1):
      ACPI: battery: Handle a negated 16-bit discharge rate

Andre Przywara (1):
      ACPICA: actbl2: MPAM: adapt to MPAM ACPI spec v3.1

Andrei Galiant (1):
      ACPI: resource: Do IRQ override on MECHREV GM7RG7M

Chad Aldreda (3):
      ACPI: pfr_update: keep the state until the last file is closed
      ACPI: pfr_update: wait for running calls in remove()
      ACPI: pfr_telemetry: keep the state until the last file is closed

Christian Loehle (2):
      ACPI: processor: Disable unsafe manual bind/unbind
      ACPI: processor: Prevent unsafe module unloading

Colin Ian King (2):
      ACPICA: components: Fix typo "Supress" -> "Suppress"
      ACPICA: components: Fix typo: "numer" -> "number"

Danny Kaehn (2):
      Documentation: ACPI: Move i2c-muxes to i2c/ subdirectory
      Documentation: ACPI: Add Silicon Labs CP2112 enumeration document

Dave Jiang (2):
      ACPICA: CEDT: RDPAS: Add missing reserved field in RDPAS structure
      ACPICA: CEDT: RDPAS: Fix incorrect field positions for RDPAS

David Cemin (1):
      ACPI: TAD: Check for a missing _GRT return object

Francisco Beltr=C3=A1n Millal=C3=A9n (1):
      ACPI: PCI: take native PME control on Apple machines

Fuad Tabba (2):
      ACPI: tools: Link include/acpi instead of copying it
      ACPI: tools: Rebuild objects when a header they include changes

Gabriel Monteiro de Souza (1):
      ACPI: EC: Honor DSDT GPE on Lenovo Ice Lake (*IIL*) laptops

George Karagounis (1):
      ACPI: fan: add missing MODULE_DESCRIPTION()

Guanghui Feng (1):
      ACPI: FPDT: Fix ioremap leak in fpdt_process_subtable() error path

Guangshuo Li (1):
      ACPI: configfs: Fix potential table item leak on removal

Hamza Mahfooz (2):
      ACPI: TAD: introduce acpi_has_rtc()
      rtc: efi: defer to the ACPI TAD if it can drive the RTC

Hanjun Guo (1):
      ACPICA: add UBRT (UnifiedBus Root Table) definitions

Hans de Goede (2):
      ACPI: button: Remove unnecessary acpi_disabled check
      ACPI: scan: Skip acpi_scan_dep_init() for processor devices

Himanshu Chauhan (1):
      ACPICA: Introduce a new HEST notification type for RISC-V SSE events

Hugo Sales (2):
      ACPI: AC: Rename thinkpad_e530_quirk() to ac_sleep_quirk()
      ACPI: AC: Add sleep quirk for ASUS ROG Flow X13 GV301Q

Iurii Trukhin (1):
      ACPICA: parser: Fix parse tree memory leak on AML execution error unw=
ind

Jamie Nguyen (4):
      ACPI: sysfs: Fix data_attr leak when creating a data file fails
      ACPI: sysfs: Expose BDAT data region
      ACPI: sysfs: Release the table references taken during init
      ACPI: sysfs: Serialize access to the table attribute list

Jaroslav Hejtmanek (1):
      ACPI: battery: Report discharging when state is 0 with nonzero
rate on battery

Jordan Brough (2):
      ACPI: battery: add acpi_ prefix to the battery hook API
      ACPI: battery: add unified battery hook mechanism

Kang Chen (3):
      ACPI: video: reject out-of-range _BQC indexes
      ACPI: processor: check the _CST register buffer length
      ACPI: property: verify nested _DSD packages

Leonard Lausen (1):
      ACPICA: Executer: Resolve package index references used as
integer operands

Maciej Strozek (1):
      ACPICA: Utilities: Fix for AcpiUtVerifyChecksum warning display

Maciej Wieczor-Retman (17):
      ACPICA: executer: Fix NULL pointer dereference in
AcpiExStoreObjectToIndex()
      ACPICA: compiler: Add _Ixx GPE object
      ACPICA: namespace: Fix possible underflow and NULL pointer dereferenc=
e
      ACPICA: iASL: Fix the truncated count of external control methods
      ACPICA: release: Update version to 20260930
      ACPICA: events: Add missing event mutex to AcpiEvClearGpeDispatchByOw=
ner()
      ACPICA: events: Remove redundant code
      ACPICA: events: Fix AcpiEvClearGpeDispatchByOwner handler type proces=
sing
      ACPICA: events: Fix GPE cleanup return after changing program state
      ACPICA: events: Handle GPEs' Notify dispatch type
      ACPICA: tables: Fix wrong table unload and notify call order
      ACPICA: tables: Fix global table read missing mutex
      ACPICA: executer: Fix copying PCC source buffer data
      ACPICA: dispatcher: Fix zero size non-NULL PCC buffer pointer
      ACPICA: utilities: Clear NextObject so the outer loop doesn't read it
      ACPICA: namespace: Fix memory leak around compiler alias flag
      ACPICA: acpica: Fix typo in the IOVT_IOMMU table definitions

Mario Limonciello (AMD) (1):
      ACPICA: Add ACPI_MSG_DEBUG to set KERN_DEBUG for debug output

Moncef Mechri (1):
      ACPI: LPIT: Avoid u64 multiplication overflow in residency counters

Munique Feitoza (1):
      ACPI: processor: idle: Add DMI quirk for HA0QING A520

Paul Menzel (1):
      ACPI: battery: Refresh the battery asynchronously after system resume

Pawel Chmielewski (3):
      ACPICA: ACPI 6.5 Add support for the MISC table
      ACPICA: iASL: Complete KEYP support
      ACPICA: tables: Fix table buffer leak when Load fails verification

Penkacelsus (1):
      ACPI: SBS: Serialize battery state refreshes

Rafael J. Wysocki (12):
      ACPI: glue: Rename struct acpi_bus_type to acpi_dev_type
      ACPI: glue: Change (un)register_acpi_dev_type() to void functions
      ACPI: glue: Simplify struct acpi_dev_type and its usage
      ACPI: TAD: Improve runtime PM handling during driver removal
      ACPI: fan: Pass struct acpi_fan pointers to functions
      ACPI: fan: Stop using driver_data pointer from struct acpi_device
      ACPI: fan: Adjust driver removal code ordering
      ACPI: fan: Add local variable dev to acpi_fan_probe()
      ACPI: fan: Use acpi_handle_debug/err() for diagnostic messages
      ACPI: TAD: Remove redundant pm_runtime_suspend() from probe
      ACPI: sysfs: Fix acpi_object_path() return value
      ACPI: utils: Add acpi_path_free and adjust acpi_handle_path()

Rong Zhang (1):
      ACPICA: parser: Set AML length for bytelist

Rui Qi (1):
      ACPI: GED: Add wake support for wake-capable interrupts

Uwe Kleine-K=C3=B6nig (The Capable Hub) (5):
      ACPI: Unify acpi_device_id list terminators
      ACPI: Drop unused .driver_data initializers in acpi_device_id arrays
      ACPI: Use named initializers for acpi_device_id arrays
      ACPI: Unify *_device_id list terminators
      PNP: Documentation improvements

Vidya Sagar (1):
      ACPICA: IORT: Add Root Complex PASID Flags field

Xiuqi Xu (1):
      ACPI: resource: Do IRQ override on MECHREVO GM6XG0X

Xu Rao (2):
      ACPI: property: Fix leaked buffers after skipped properties
      ACPI: property: Do not free embedded subnode packages

Zenghui Yu (1):
      ACPI: APEI: EINJ: Validate length of the Vendor Error Type
Extension structure

Zhu Jun (1):
      ACPI: tools: ec: Validate write values before narrowing

ikaros (8):
      ACPICA: Events: Clear GPE dispatch by owner during table unload
      ACPICA: executer: Add bounds checking for PCC field read access
      ACPICA: Validate 4-char field names before namespace lookup
      ACPICA: Improve error handling in table loading process
      ACPICA: executer: Add bounds checking for PCC field write access
      ACPICA: tables: Fix heap-buffer-overflow in AcpiTbFindTable
      ACPICA: Fix object reference update to skip non-local notify types
      ACPICA: namespace: Recognize alias node types in detach

kagaminehaku (1):
      ACPI: resource: Add IRQ1 override quirk for MECHREVO Jiaolong15 GM5RG=
EE

purofle (1):
      ACPICA: fix: build error with gcc 16: unused-but-set-variable

---------------

 Documentation/ABI/testing/sysfs-firmware-acpi      |  12 +
 Documentation/admin-guide/pnp.rst                  |  24 +-
 .../firmware-guide/acpi/{ =3D> i2c}/i2c-muxes.rst    |   0
 .../firmware-guide/acpi/i2c/silabs,cp2112.rst      | 123 +++++
 Documentation/firmware-guide/acpi/index.rst        |   3 +-
 drivers/acpi/Kconfig                               |   5 +
 drivers/acpi/Makefile                              |   1 +
 drivers/acpi/ac.c                                  |  22 +-
 drivers/acpi/acpi_apd.c                            |  46 +-
 drivers/acpi/acpi_configfs.c                       |  16 +-
 drivers/acpi/acpi_fpdt.c                           |   8 +
 drivers/acpi/acpi_lpit.c                           |  20 +-
 drivers/acpi/acpi_memhotplug.c                     |   4 +-
 drivers/acpi/acpi_pad.c                            |   4 +-
 drivers/acpi/acpi_platform.c                       |  12 +-
 drivers/acpi/acpi_pnp.c                            | 514 ++++++++++-------=
----
 drivers/acpi/acpi_processor.c                      |  13 +-
 drivers/acpi/acpi_tad.c                            |  73 ++-
 drivers/acpi/acpi_video.c                          |  13 +-
 drivers/acpi/acpica/acevents.h                     |   4 +
 drivers/acpi/acpica/acglobal.h                     |   2 +-
 drivers/acpi/acpica/acpredef.h                     |   1 +
 drivers/acpi/acpica/acutils.h                      |   3 +
 drivers/acpi/acpica/dsfield.c                      |  24 +
 drivers/acpi/acpica/evgpe.c                        | 355 ++++++++++++++
 drivers/acpi/acpica/exconfig.c                     |   3 +-
 drivers/acpi/acpica/exconvrt.c                     |   4 +-
 drivers/acpi/acpica/exfield.c                      | 105 +++--
 drivers/acpi/acpica/exresop.c                      |  26 ++
 drivers/acpi/acpica/exstore.c                      |  20 +-
 drivers/acpi/acpica/extrace.c                      |   2 +-
 drivers/acpi/acpica/nsaccess.c                     |   2 +-
 drivers/acpi/acpica/nsobject.c                     |   7 +-
 drivers/acpi/acpica/nsxfname.c                     |   8 +
 drivers/acpi/acpica/psargs.c                       |   8 +-
 drivers/acpi/acpica/psloop.c                       |   5 +-
 drivers/acpi/acpica/psobject.c                     |   1 -
 drivers/acpi/acpica/psparse.c                      |  16 +-
 drivers/acpi/acpica/tbdata.c                       |  32 +-
 drivers/acpi/acpica/tbfind.c                       |  16 +-
 drivers/acpi/acpica/utcksum.c                      |   3 +-
 drivers/acpi/acpica/utdebug.c                      |   9 +-
 drivers/acpi/acpica/utdelete.c                     |   5 +
 drivers/acpi/apei/einj-core.c                      |   6 +
 drivers/acpi/apei/ghes-nvidia.c                    |   2 +-
 drivers/acpi/apei/ghes.c                           |   2 +-
 drivers/acpi/arm64/amba.c                          |   6 +-
 drivers/acpi/arm64/mpam.c                          |   6 +-
 drivers/acpi/battery.c                             | 281 ++++-------
 drivers/acpi/battery_hooks.c                       | 159 +++++++
 drivers/acpi/bus.c                                 |   2 +-
 drivers/acpi/button.c                              |  27 +-
 drivers/acpi/container.c                           |   8 +-
 drivers/acpi/device_sysfs.c                        |  13 +-
 drivers/acpi/dptf/dptf_pch_fivr.c                  |  14 +-
 drivers/acpi/dptf/dptf_power.c                     |  38 +-
 drivers/acpi/ec.c                                  |  41 +-
 drivers/acpi/evged.c                               |  38 +-
 drivers/acpi/fan.h                                 |   4 +-
 drivers/acpi/fan_attr.c                            |  29 +-
 drivers/acpi/fan_core.c                            |  87 ++--
 drivers/acpi/glue.c                                |  61 +--
 drivers/acpi/hed.c                                 |   4 +-
 drivers/acpi/loongarch/iovt.c                      |   6 +-
 drivers/acpi/mipi-disco-img.c                      |   2 +-
 drivers/acpi/nfit/core.c                           |   4 +-
 drivers/acpi/osi.c                                 |   2 +-
 drivers/acpi/pci_link.c                            |   4 +-
 drivers/acpi/pci_root.c                            |  11 +-
 drivers/acpi/pci_slot.c                            |   2 +-
 drivers/acpi/pfr_telemetry.c                       | 106 ++++-
 drivers/acpi/pfr_update.c                          | 131 ++++--
 drivers/acpi/pmic/intel_pmic_bxtwc.c               |   2 +-
 drivers/acpi/pmic/intel_pmic_chtdc_ti.c            |   2 +-
 drivers/acpi/pmic/intel_pmic_chtwc.c               |   2 +-
 drivers/acpi/power.c                               |   2 +-
 drivers/acpi/processor_driver.c                    |  32 +-
 drivers/acpi/processor_idle.c                      |   6 +-
 drivers/acpi/property.c                            |  18 +-
 drivers/acpi/resource.c                            |  19 +
 drivers/acpi/sbs.c                                 |  24 +-
 drivers/acpi/sbshc.c                               |   6 +-
 drivers/acpi/scan.c                                |  50 +-
 drivers/acpi/sleep.c                               |   2 +-
 drivers/acpi/sysfs.c                               |  95 +++-
 drivers/acpi/thermal.c                             |   6 +-
 drivers/acpi/tiny-power-button.c                   |   6 +-
 drivers/acpi/utils.c                               |  19 +-
 drivers/acpi/video_detect.c                        |   2 +-
 drivers/acpi/x86/blacklist.c                       |   2 +-
 drivers/acpi/x86/cmos_rtc.c                        |   2 +-
 drivers/acpi/x86/lpss.c                            |  58 +--
 drivers/acpi/x86/s2idle.c                          |  14 +-
 drivers/acpi/x86/utils.c                           |  22 +-
 drivers/gpu/drm/drm_sysfs.c                        |  14 +-
 drivers/platform/x86/acer-wmi-battery.c            |   2 +-
 drivers/platform/x86/asus-wmi.c                    |   4 +-
 drivers/platform/x86/ayaneo-ec.c                   |   2 +-
 drivers/platform/x86/dell/dell-laptop.c            |   4 +-
 drivers/platform/x86/dell/dell-wmi-ddv.c           |   2 +-
 drivers/platform/x86/fujitsu-laptop.c              |   4 +-
 drivers/platform/x86/hp/hp-wmi.c                   |   2 +-
 drivers/platform/x86/huawei-wmi.c                  |   4 +-
 drivers/platform/x86/lenovo/ideapad-laptop.c       |   4 +-
 drivers/platform/x86/lenovo/thinkpad_acpi.c        |   4 +-
 drivers/platform/x86/lenovo/wmi-other.c            |   4 +-
 drivers/platform/x86/lg-laptop.c                   |   4 +-
 drivers/platform/x86/msi-ec.c                      |   4 +-
 drivers/platform/x86/oxpec.c                       |   2 +-
 drivers/platform/x86/samsung-galaxybook.c          |   3 +-
 drivers/platform/x86/samsung-laptop.c              |   4 +-
 drivers/platform/x86/system76_acpi.c               |   4 +-
 drivers/platform/x86/toshiba_acpi.c                |   4 +-
 drivers/platform/x86/uniwill/uniwill-acpi.c        |   2 +-
 drivers/power/supply/cros_charge-control.c         |   2 +-
 drivers/rtc/Kconfig                                |   5 +
 drivers/rtc/rtc-efi.c                              |   4 +
 drivers/thunderbolt/acpi.c                         |  71 ++-
 drivers/thunderbolt/tb.h                           |   4 +-
 drivers/usb/core/usb-acpi.c                        |  47 +-
 drivers/usb/core/usb.h                             |   4 +-
 include/acpi/acpi_bus.h                            |  14 +-
 include/acpi/acpixf.h                              |   2 +-
 include/acpi/actbl1.h                              |   6 +-
 include/acpi/actbl2.h                              | 200 +++++++-
 include/acpi/battery.h                             |  16 +-
 include/acpi/platform/aclinux.h                    |   1 +
 include/linux/acpi.h                               |  19 +-
 tools/power/acpi/Makefile.rules                    |  15 +-
 tools/power/acpi/tools/ec/ec_access.c              |   9 +-
 130 files changed, 2425 insertions(+), 1132 deletions(-)
